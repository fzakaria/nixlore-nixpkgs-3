From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-env --install fails on installer ISO
Date: Thu, 14 May 2020 13:23:16 +0000
Message-ID: <87818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87818
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Using `nix-env --install`on the installer as the `nixos` user fails with
`error: cannot open connection to remote store 'daemon': reading from file: Connection reset by peer`.
This gets logged to the journal:
```
May 14 13:12:33 nixos systemd[1]: nix-daemon.socket: Failed to queue service startup job (Maybe the service file is missing or not a non-template unit?): Unit nix-store.mount is masked.
May 14 13:12:33 nixos systemd[1]: nix-daemon.socket: Failed with result 'resources'.
```

After executing the same command as root (which is successful), it instead fails with
`error: cannot connect to daemon at '/nix/var/nix/daemon-socket/socket': Connection refused`.
Nothing is logged to the journal.

I have observed the same behavior for nix-build.

### Steps to reproduce
1. Start Plasma5 Live CD.
2. Open Konsole.
3. Run `nix-env -iA nixos.hello`
4. Run `sudo nix-env -iA nixos.hello`
4. Run `nix-env -iA nixos.hello`

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 5.6.0, NixOS, 20.03.1844.a4f8cec54dc (Markhor)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.4`
 - channels(root): `"nixos-20.03.1844.a4f8cec54dc"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos

---
GitHub: https://github.com/NixOS/nixpkgs/issues/87818
