From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ZNC Module doesn't manage to create the data directory on first start
Date: Fri, 12 Aug 2016 21:15:58 +0000
Message-ID: <17704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17704
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
```
Aug 12 17:11:39 NdNdNx systemd[1]: Starting ZNC Server...
Aug 12 17:11:39 NdNdNx znc-pre-start[6167]: /nix/store/w8vzn0lsahbd9sfh0v30x65qwq6xrpa8-coreutils-8.25/bin/mkdir: cannot create directory ‘/var/lib/znc’: Permission denied
Aug 12 17:11:39 NdNdNx systemd[1]: znc.service: Control process exited, code=exited status=1
Aug 12 17:11:39 NdNdNx systemd[1]: Failed to start ZNC Server.
```
### Steps to reproduce
1. Enable znc for the first time with all defaults
``` nix
  services.znc = {
    enable = true;
    user = "grahamc";

    confOptions = {
      userName = "grahamc";
      nick = "grahamc";
    };
  };

```
## Technical details
```
➜  ~  nixos-version                                                                                                            ~
16.03.1083.d745044 (Emu)
➜  ~  nix-env --version                                                                                                        ~
nix-env (Nix) 1.11.2
➜  ~  nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion                                                                 ~
"16.03.1083.d745044"
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17704
