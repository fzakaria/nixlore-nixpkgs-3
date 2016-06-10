From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: urxvtc sometimes stops working
Date: Fri, 10 Jun 2016 09:27:24 +0000
Message-ID: <16115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16115
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I call `urxvtd` like [this](https://github.com/magnetophon/nixosConfig/blob/947b425761e78651d3b35c7cbc1188b4dd0df853/common.nix#L90).

After a reboot, it always works for a while, but then sometimes, when I try to run `urxvtc`, I get:

```
urxvt: can't fork, aborting.
```

Other times, I get:

```
unable to connect to the rxvt-unicode daemon: Connection refused
```

`urxvtd -q -o -f` is still running, taking up about 2G of RAM.

When I start another instance of `urxvtd`, `urxvtc` starts working again.

When I kill the original instance, all clients die, and a new (working) daemon starts. 

Idk how to troubleshoot further.
### Steps to reproduce

idk, sorry.
## Technical details
- System: 16.03.git.becde1fM (Emu)
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: 16.03.659.011ea84

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16115
