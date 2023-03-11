From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `writeTextFile` fails when building for a different platform
Date: Sat, 11 Mar 2023 03:35:03 +0000
Message-ID: <39664.c1464812331@nixpkgs.nixlore.dev>
In-Reply-To: <39664@nixpkgs.nixlore.dev>
References: <39664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39664#issuecomment-1464812331
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/2ce9b9842b5e63884dfc3dea6689769e2a1ea309/pkgs/build-support/trivial-builders.nix#L257-L259 the scripts are dry run with the shell and --system isn't cross-compilation so it won't work

`nix-build -A removeReferencesTo '<nixpkgs>' --option crossSystem aarch64-linux` works
