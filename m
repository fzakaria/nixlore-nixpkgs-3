From: "twhitehead" <twhitehead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnuplot broken by bf132e6 (syntax error) for earlier nix versions
Date: Sat, 13 Jan 2018 17:33:37 +0000
Message-ID: <33833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33833
X-GitHub-Login: twhitehead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Older versions of `nix-build` (e.g., 1.11.7, but not 1.12pre5788_e3013543) choke on the way `${` was escaped in commit bf132e64

> error: syntax error, unexpected $undefined, expecting IND_STR or DOLLAR_CURLY or IND_STRING_CLOSE, at /home/tyson/nixpkgs/pkgs/tools/graphics/gnuplot/default.nix:42:44

### Steps to reproduce

With an older nix (e.g., 1.11.7) run the following

```
git clone git@github.com:NixOS/nixpkgs.git
cd nixpkgs
nix-build -A gnuplot
```

## Technical details

@orivej Looks like `'$'{`causes earlier nix versions to explode.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/33833
