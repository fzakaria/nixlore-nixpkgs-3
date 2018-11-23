From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Impure GNU specific sed usage
Date: Fri, 23 Nov 2018 13:57:04 +0000
Message-ID: <50952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50952
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
For example `pkgs/build-support/fetchgit/nix-prefetch-git` contains the GNU extension of POSIX to use `+` as "one or more" of the preceding. 

Since not everyone has a working memory of POSIX, allow me to demonstrate: 

`echo a | sed --posix 's|[a]\+||'`
returns 
`a` instead of empty result (removing --posix would return an empty result). 

I don't mind using gnused, but I do mind such non portable usage patterns. 

The goal of this message is to align on what implementation of sed we support when the source file does not explicitly mention `gnused`. 

In particular, we should qualify all usages that are not compatible with POSIX to be bugs in any of the repositories under the NixOS organisation.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/50952
