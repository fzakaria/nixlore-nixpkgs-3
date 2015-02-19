From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: clang calls readlink on PATH
Date: Thu, 19 Feb 2015 02:43:55 +0000
Message-ID: <6447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6447
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A tool like GHC will stash away a full path to clang to use for, eg, linking. But when this invocation to clang occurs outside of nix-shell, I get error messages about an invalid flag, `-f`, being passed to `readlink`. In `nix-shell`, everything is fine. So it seems as though a `clang` from the nix store is being invoked, but it, in turn, is invoking `readlink` on PATH which, on darwin, is different from the one in the nix `stdenv`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6447
