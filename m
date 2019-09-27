From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Expandable variables must be wrapped in {}
Date: Fri, 27 Sep 2019 05:16:42 +0000
Message-ID: <69631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69631
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Noticed some weird errors in journalctl log so I thought I'd report them here in case they are important:
```
Sep 27 08:10:08 leevi sudo[1940]: jluttine : TTY=pts/1 ; PWD=/home/jluttine ; USER=root ; COMMAND=/run/wrappers/bin/su
Sep 27 08:10:08 leevi sudo[1940]: pam_env(sudo:session): Expandable variables must be wrapped in {} <$HOME/.icons:$HOME/.local/share/icons:@{HOME}/.nix-profile/share/icons:@{HOME}/.nix-profile/share/pixmaps:/etc/profiles/per-user/@{PAM_USER}/share/icons:/etc/profiles/per->
Sep 27 08:10:08 leevi sudo[1940]: pam_env(sudo:session): Expandable variables must be wrapped in {} <$HOME/.local/share/icons:@{HOME}/.nix-profile/share/icons:@{HOME}/.nix-profile/share/pixmaps:/etc/profiles/per-user/@{PAM_USER}/share/icons:/etc/profiles/per-user/@{PAM_US>
Sep 27 08:10:08 leevi sudo[1940]: pam_unix(sudo:session): session opened for user root by (uid=0)
Sep 27 08:10:08 leevi su[1941]: Successful su for root by root
Sep 27 08:10:08 leevi su[1941]: pam_env(su:session): Expandable variables must be wrapped in {} <$HOME/.icons:$HOME/.local/share/icons:@{HOME}/.nix-profile/share/icons:@{HOME}/.nix-profile/share/pixmaps:/etc/profiles/per-user/@{PAM_USER}/share/icons:/etc/profiles/per-user>
Sep 27 08:10:08 leevi su[1941]: pam_env(su:session): Expandable variables must be wrapped in {} <$HOME/.local/share/icons:@{HOME}/.nix-profile/share/icons:@{HOME}/.nix-profile/share/pixmaps:/etc/profiles/per-user/@{PAM_USER}/share/icons:/etc/profiles/per-user/@{PAM_USER}/>
Sep 27 08:10:08 leevi su[1941]: pam_unix(su:session): session opened for user root by (uid=0)
```
**To Reproduce**
Steps to reproduce the behavior:
1. `sudo su`

I don't see anything broken, so maybe this doesn't matter. But they are in red color in the logs so it looks like they are important.

**Expected behavior**

No `Expandable variables must be wrapped ...` messages in the logs.

**Metadata**
```
$ nix run nixpkgs.nix-info -c nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.74, NixOS, 20.03.git.0adcf14 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - nixpkgs: `/etc/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/69631
