From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add libedit to clang-tools-extra
Date: Wed, 15 Apr 2020 11:09:38 +0000
Message-ID: <85217.c613974123@nixpkgs.nixlore.dev>
In-Reply-To: <85217@nixpkgs.nixlore.dev>
References: <85217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85217#issuecomment-613974123
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It turns out that the lineeditor component is part of llvm, and rebuilding llvm like so, fixes the issue;
```
nix-shell -I nixpkgs=channel:nixos-unstable -p "(llvmPackages_10.extend (self: super: { llvm = super.llvm.overrideAttrs (old: { buildInputs = old.buildInputs ++ [ pkgs.libedit ]; }); })  ).clang-unwrapped" -v
```
