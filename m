From: "lynuxx73-afk" <lynuxx73-afk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild --target-host fails over ssh with --use-remote-sudo and `RequestTTY=force` in NIX_SSHOPTS
Date: Wed, 23 Dec 2026 17:52:27 +0000
Message-ID: <282856.c8002922846@nixpkgs.nixlore.dev>
In-Reply-To: <282856@nixpkgs.nixlore.dev>
References: <282856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282856#issuecomment-8002922846
X-GitHub-Login: lynuxx73-afk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I reproduced and verified this on current `nixos-rebuild` (`26.11` "Zokor", `nixpkgs` @ `312c8f75ae877a556ab5106edf0dbfe87f694515`, `nix 2.35.6`, `OpenSSH_10.6p2`) using an isolated container testbed with separate `/nix/store` instances, an incompressible `150 MiB` (`157,286,400` bytes) store path, `wheelNeedsPassword = true`, and WAN traffic shaping (`25 Mbit/s` HTB + `60 ms` RTT via `tc netem`).

Although this issue remains formally open (`stale`), the default workflow in modern Python-based `nixos-rebuild` (`pkgs/by-name/ni/nixos-rebuild/src/nixos_rebuild/`) already solves it natively.

### Root Cause
1. **Binary NAR stream vs PTY line discipline & SSH escapes:** `nix copy` / `nix-copy-closure` requires an 8-bit clean binary channel over SSH (`stdin`/`stdout`). Forcing a remote PTY (`NIX_SSHOPTS="-tt"` or `RequestTTY=force`) enables kernel TTY line discipline (`ICRNL`, `ONLCR`, `ISIG`, `IXON`) and OpenSSH client escape sequences (`~I`, `~#`, `~?`, `~v`, `~.`). When high-entropy binary payloads hit these sequences, the client intercepts/strips escape bytes or injects terminal control output into the stream, breaking framing so the remote store receiver (`nix-store --serve` / `nix-daemon --stdio`) aborts mid-transfer (`Broken pipe` / `unexpected EOF`).
2. **Privilege separation:** Copying store paths (`copy_closure`) does **not** require `sudo` — it talks directly to `nix-daemon` (requiring either `nix.settings.trusted-users` — note: root-equivalent, so `wheelNeedsPassword = true` does not mitigate SSH key compromise — or signed store paths via `nix store sign` + `trusted-public-keys`). Only profile activation (`nix-env --set` + `switch-to-configuration`) requires elevation.

### Native Solutions (Already Supported in `nixos-rebuild`)
No `NOPASSWD` rules or remote PTY workarounds are needed:

1. **Recommended (`sudo` with local password prompt + `--stdin`):**
   - Target configuration:
     ```nix
     nix.settings.trusted-users = [ "root" "your_user" ];
     security.sudo.wheelNeedsPassword = true;
     ```
   - Deploy command (ensure no `-t`/`-tt` is passed and `RequestTTY` is not set to `yes`/`force` in `~/.ssh/config`):
     ```bash
     nixos-rebuild switch --flake .#target --target-host user@host --sudo --ask-elevate-password
     ```
     *(Or the deprecated alias `--use-remote-sudo --ask-sudo-password`.)*
   - `nixos-rebuild` prompts locally via `getpass`, copies the closure over a clean 8-bit SSH channel without a PTY, and passes the password via `stdin` to `sudo --prompt= --stdin` (`elevate.py`) only during activation.

2. **Alternative without `sudo` (`run0` / `polkit`):**
   - Enable `polkit` (`security.run0.enable`) on the target and `system.tools.nixos-rebuild.enableRun0Elevation = true` in the deployed configuration (after copying the closure, `nixos-rebuild` invokes `<toplevel>/sw/bin/polkit-stdin-agent --password-fd=0` via `systemd-run --uid=0 --pipe`):
     ```bash
     nixos-rebuild switch --flake .#target --target-host user@host --elevate=run0 --ask-elevate-password
     ```
### Verification Summary (`150 MiB` closure over `25 Mbit/s`, `60 ms` RTT)
- `NIX_SSHOPTS="-tt"` + `--use-remote-sudo`: aborted mid-transfer (~62s total including eval/build), with OpenSSH escape sequences (`~#`, `~?`, `~v`) triggered on stderr before failing with `error: write of 12288 bytes: Broken pipe`.
- `--sudo` without `--ask-elevate-password`: transferred the full `150 MiB` closure cleanly (~91s total), failing only at activation (`sudo: a terminal is required`).
- `--sudo --ask-elevate-password` and `--elevate=run0 --ask-elevate-password`: both completed the full `150 MiB` transfer and system switch (~89–90s total; ~61s transfer + ~29s eval/build/activation), with identical `SHA-256` checksums on source and target and `nix-store --verify --check-contents` returning `0`.

Since `nixos-rebuild` natively separates the 8-bit copy channel from local password collection (`--ask-elevate-password`) and explicitly warns against `-tt` in `NIX_SSHOPTS`, this issue can be closed as resolved (explicitly passing `-o RequestTTY=no` for `copy_closure` could be tracked separately if hardening against `RequestTTY force` in `~/.ssh/config` is desired).
