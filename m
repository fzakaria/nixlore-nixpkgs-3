From: "gridaphobe" <gridaphobe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] kill libiconvOr*
Date: Thu, 05 Feb 2015 05:20:16 +0000
Message-ID: <6166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6166
X-GitHub-Login: gridaphobe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The pure-darwin branch doesn't include libiconv in its libc the way glibc does, nor does it let nixpkgs link against apple's libiconv (for obvious reasons). So we've had to make a lot of packages more explicit about their dependence on libiconv, and have merged all the libiconvOr variants into a single libiconv that points to glibc on linux and libiconv on darwin.

An alternative approach would be to just bundle libiconv with the darwin stdenv, but @copumpkin has strong feelings against this :smile:.

The downside to this PR is that it will cause major rebuilding on linux.

/cc @shlevy @edolstra

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6166
base-commit: 362d75975045c185e67cb0b66baa43d4d5e337c4
