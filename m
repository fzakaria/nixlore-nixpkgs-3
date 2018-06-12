From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neovim: 0.2.2 -> 0.3.0
Date: Tue, 12 Jun 2018 09:17:46 +0000
Message-ID: <41873.rc194668780@nixpkgs.nixlore.dev>
In-Reply-To: <41873.patch.b494ef4db685@nixpkgs.nixlore.dev>
References: <41873@nixpkgs.nixlore.dev> <41873.patch.b494ef4db685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41873#discussion_r194668780
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/default.nix b/pkgs/applications/editors/neovim/default.nix
> @@ -32,6 +32,7 @@ let
>        luaPackages.lua
>        gperf
>      ] ++ optional withJemalloc jemalloc
> +      ++ optional stdenv.isDarwin libiconv

This is a blind fix. Let's see if it works.
