From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: logToJournal breaks when journald is stopped and started
Date: Thu, 09 Jun 2016 17:38:41 +0000
Message-ID: <16096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16096
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`services.xserver.displayManager.logToJournal` uses `systemd-cat` to achieve writing session error logs to journald. Unfortunately, this breaks when journald is restarted by stopping and starting, i.e. during `nixos-rebuild switch`. After this, all applications that try to write something to stderr immediately fail (with SIGPIPE I presume).

I suspect that's because while (usually) journald is accessed through its own API or `syslog(3)` its restarts are handled gracefully -- however, what `systemd-cat` must be doing is opening some pipe or socket, `dup2`ing it into `STDERR_HANDLE` and `exec`ing the target program. This, of course, would fail when the handle is invalidated (e.g. because the target process is stopped), and there's nothing to reopen it properly.
### Steps to reproduce
1. Run gajim from the system menu or somehow else inside X11, _not_ from a terminal where stderr and stdout are hooked. I use `XMonad.Prompt`.
2. Observe that it works.
3. Run:
```
# systemctl stop systemd-journald
# systemctl start systemd-journald
```
1. Try running gajim again. Observe that it fails.
2. Try running gajim from a terminal. Observe success.

Not only gajim of course, other apps start to misbehave in strange ways. For example taffybar fails after some time running like this and I cannot longer restart it from XMonad prompt, only from a terminal.

This can be workarounded by setting `logToJournal = false`.
## Technical details
- System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...) 16.09.git.5607ab6 (Flounder)
- Nix version: (run `nix-env --version`) nix-env (Nix) 1.12pre4523_3b81b26
- Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`) 16.09.git.5607ab6M

cc @edolstra

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16096
