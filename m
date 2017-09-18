From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mesos: 1.1.1 -> 1.4.0
Date: Mon, 18 Sep 2017 17:53:15 +0000
Message-ID: <29515.rc139493799@nixpkgs.nixlore.dev>
In-Reply-To: <29515.patch.3fd496c1a2e0@nixpkgs.nixlore.dev>
References: <29515@nixpkgs.nixlore.dev> <29515.patch.3fd496c1a2e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29515#discussion_r139493799
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/mesos/default.nix b/pkgs/applications/networking/cluster/mesos/default.nix
> @@ -41,8 +41,14 @@ in stdenv.mkDerivation rec {
>      ./nixos.patch
>    ];
>  
> +  nativeBuildInputs = [
> +    autoreconfHook
> +    autoconf
> +    automake
> +    libtool

You don't need `autoconf`, `automake` and `libtool` when including `autoreconfHook`
