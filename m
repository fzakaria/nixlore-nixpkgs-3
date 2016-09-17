From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] czmqpp: init at 1.2.0
Date: Sat, 17 Sep 2016 10:47:54 +0000
Message-ID: <18643.rc79281525@nixpkgs.nixlore.dev>
In-Reply-To: <18643.patch.295bb3adf73c@nixpkgs.nixlore.dev>
References: <18643@nixpkgs.nixlore.dev> <18643.patch.295bb3adf73c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18643#discussion_r79281525
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/czmqpp/default.nix b/pkgs/development/libraries/czmqpp/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    owner = "zeromq";
> +    repo = "czmqpp";
> +    rev = "v${version}";
> +    sha256 = "0z8lwq53yk4h7pgibicx3q9idz15qb95r0pjpz0j5vql6qh46rja";
> +  };
> +
> +  meta = with stdenv.lib; {
> +    homepage = "https://github.com/zeromq/czmqpp";

You can also do `inherit (src.meta) homepage` here.
