From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Added composable version of `filterSource` to `lib`
Date: Tue, 02 Jan 2018 05:54:06 +0000
Message-ID: <33312.c354706732@nixpkgs.nixlore.dev>
In-Reply-To: <33312@nixpkgs.nixlore.dev>
References: <33312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33312#issuecomment-354706732
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It'd be nice if we could transparently use `lib.filterSource` on all kinds of sources inputs, including `builtins.filterSource`, `fetchFromGitHub`, and of course paths. Would eliminate the [complexity in `callCabal2nix`](https://github.com/NixOS/nixpkgs/blob/56518ff5ac232b41a96f3c191103e309309cbe9e/pkgs/development/haskell-modules/make-package-set.nix#L143). Of course it would only be beneficial on paths, but it would be convenient nonetheless.
