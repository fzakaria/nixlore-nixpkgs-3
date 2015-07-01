From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `fetchgit` with `leaveDotGit = true` is still not completely deterministic
Date: Wed, 01 Jul 2015 00:02:01 +0000
Message-ID: <8567.c117375397@nixpkgs.nixlore.dev>
In-Reply-To: <8567@nixpkgs.nixlore.dev>
References: <8567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8567#issuecomment-117375397
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Neither the [cargo derivation](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/tools/build-managers/cargo/default.nix) nor my `nix-prefetch-git` command used the `deepClone` option, they only used `leaveDotGit` and the option to fetch submodules.

Regarding git, I was using version `2.4.1` when I ran the `nix-prefetch-git` command.
However, I don't know with which git version my pre-existing `cargo` source was downloaded with. Apparently, the build logs of `fetchgit` derivations don't mention the git version...
