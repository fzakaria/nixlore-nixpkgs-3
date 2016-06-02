From: "anderspapitto" <anderspapitto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: s3cmd does not work from nix-shell (even without --pure)
Date: Thu, 02 Jun 2016 16:10:04 +0000
Message-ID: <15933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15933
X-GitHub-Login: anderspapitto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description/Steps to reproduce

I have s3cmd installed globally via environment.systemPackages
```
[anders@gurney:~/devel/card-game]
$ s3cmd ls
[anders@gurney:~/devel/card-game]
$ nix-shell -p s3cmd

[nix-shell:~/devel/card-game]$ s3cmd ls
ERROR: SSL certificate verification failure: [SSL: CERTIFICATE_VERIFY_FAILED] certificate verify failed (_ssl.c:590)
```
## Technical details
```
[anders@gurney:~/devel/card-game]
$ nixos-version
16.09.git.1ceb6ea (Flounder)
[anders@gurney:~/devel/card-game]
$ nix-env --version
nix-env (Nix) 1.11.2
[anders@gurney:~/devel/card-game]
$ nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion
"16.09.git.1ceb6ea"
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15933
