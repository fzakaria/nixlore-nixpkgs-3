From: "mitchmindtree" <mitchmindtree@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildRustPackage does not work with private/ssh dependencies
Date: Thu, 22 Feb 2024 23:53:05 +0000
Message-ID: <37010.c1960529291@nixpkgs.nixlore.dev>
In-Reply-To: <37010@nixpkgs.nixlore.dev>
References: <37010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37010#issuecomment-1960529291
X-GitHub-Login: mitchmindtree
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Small update: we managed to get `buildRustPackage` working by enabling the `cargoLock.allowBuiltinFetchGit = true;` option (see [end of this section](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/rust.section.md#importing-a-cargolock-file-importing-a-cargolock-file)). From my understanding, this tells nix to use [`builtins.fetchGit`](https://nixos.org/manual/nix/stable/language/builtins.html), which *does* use the user's local git, and in turn supports your local ssh-agent access (if you have it enabled).
