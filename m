From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dqlite: 0.2.6 -> 1.0.0
Date: Tue, 03 Sep 2019 10:58:44 +0000
Message-ID: <67955.rc320212140@nixpkgs.nixlore.dev>
In-Reply-To: <67955.rc320122226@nixpkgs.nixlore.dev>
References: <67955@nixpkgs.nixlore.dev> <67955.rc320122226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67955#discussion_r320212140
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/raft/default.nix b/pkgs/development/libraries/raft/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +, autoreconfHook
> +, pkgconfig
> +, libuv
> +}:
> +
> +let
> +  pname = "raft";
> +  version = "0.9.5";

I prefer not to use `rec`, it sacrifices overrides for nothing but syntactical convenience.
