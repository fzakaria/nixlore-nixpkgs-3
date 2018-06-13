From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neovim: 0.2.2 -> 0.3.0
Date: Wed, 13 Jun 2018 03:30:46 +0000
Message-ID: <41873.rc194947810@nixpkgs.nixlore.dev>
In-Reply-To: <41873.rc194668780@nixpkgs.nixlore.dev>
References: <41873@nixpkgs.nixlore.dev> <41873.rc194668780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41873#discussion_r194947810
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/default.nix b/pkgs/applications/editors/neovim/default.nix
> @@ -32,6 +32,7 @@ let
>        luaPackages.lua
>        gperf
>      ] ++ optional withJemalloc jemalloc
> +      ++ optional stdenv.isDarwin libiconv

Note that we almost always want to unconditionally add libiconv. Things like musl will also need it as well.
