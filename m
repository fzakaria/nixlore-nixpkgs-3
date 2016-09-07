From: "mogorman" <mogorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wget and curl do not have letsencrypt ca accessible.
Date: Wed, 07 Sep 2016 22:38:45 +0000
Message-ID: <18411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18411
X-GitHub-Login: mogorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

wget, curl, and possibly other commands don't have cert setup correctly.  i can navigate to my site home.rldn.net without problem in firefox and in chromium.
### Steps to reproduce

$ wget home.rldn.net
--2016-09-07 18:35:21--  http://home.rldn.net/
Resolving home.rldn.net (home.rldn.net)... 192.168.1.128
Connecting to home.rldn.net (home.rldn.net)|192.168.1.128|:80... connected.
HTTP request sent, awaiting response... 302 Found
Location: https://home.rldn.net/ [following]
--2016-09-07 18:35:21--  https://home.rldn.net/
Connecting to home.rldn.net (home.rldn.net)|192.168.1.128|:443... connected.
ERROR: cannot verify home.rldn.net's certificate, issued by ‘CN=Let's Encrypt Authority X3,O=Let's Encrypt,C=US’:
  Unable to locally verify the issuer's authority.
To connect to home.rldn.net insecurely, use `--no-check-certificate'.
## Technical details

16.09beta133.ebe7f35 (Flounder)
nix-env (Nix) 1.11.4
"16.09beta133.ebe7f35"
Linux toadman 4.7.2 #1-NixOS SMP Sat Aug 20 16:11:18 UTC 2016 x86_64 GNU/Linux
- System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
- Nix version: (run `nix-env --version`)
- Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/18411
