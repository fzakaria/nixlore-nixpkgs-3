From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: su inside tmux window: pam_authenticate: Error in service module
Date: Sun, 18 May 2014 17:22:21 +0000
Message-ID: <2686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2686
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Open tmux or screen, then `su`, and I get: `Error in service module`. Does it happen to you as well? This is my su pam module:

```
# Account management.
account sufficient pam_unix.so

# Authentication management.
auth sufficient pam_rootok.so
auth required pam_wheel.so
auth required pam_tally.so
auth sufficient pam_unix.so  likeauth
auth required   pam_deny.so

# Password management.
password requisite pam_unix.so nullok sha512

# Session management.
session required pam_unix.so
session optional pam_xauth.so xauthpath=/nix/store/d6qd7hdifbkl1a2ga5z8xhlkr3qfnbnh-xauth-1.0.9/bin/xauth systemuser=99
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/2686
