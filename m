From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sage brings its own curl in PATH
Date: Wed, 11 Apr 2018 16:03:00 +0000
Message-ID: <38777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38777
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
For some time I have had this kind of error
```
teto@jedha> git fetch upstream                                                                                                                                     fatal: unable to access 'https://github.com/nixos/nixpkgs.git/': Protocol "https" not supported or disabled in libcurl
```

I finally decide to investigate
```

teto@jedha> which curl                                                                ~
/home/teto/.nix-profile/bin/curl
teto@jedha> readlink -f $(which curl)                                                 ~
/nix/store/5i230cg5mixkdg6ah422fw783ahb2d27-sage-8.1/bin/curl
```
after running nix-env -e sage, everything works normally. The solution is a long shot but it is to package sage with nix dependencies rather than as a whole blob.

### Steps to reproduce
`nix-env -iA sage`
then tries to use curl on https



## Technical details
nixos-18.03.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/38777
