From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keeperrl: init at alpha28
Date: Tue, 20 Aug 2019 21:36:45 +0000
Message-ID: <67076.rc315914788@nixpkgs.nixlore.dev>
In-Reply-To: <67076.rc315900480@nixpkgs.nixlore.dev>
References: <67076@nixpkgs.nixlore.dev> <67076.rc315900480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67076#discussion_r315914788
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/keeperrl/default.nix b/pkgs/games/keeperrl/default.nix
> @@ -0,0 +1,81 @@
> [...]
> +
> +with stdenv.lib;
> +
> +let
> +  pname = "keeperrl";
> +
> +in stdenv.mkDerivation rec {
> +  name = "${pname}-${version}";

oh, i think you're right, it would get shadowed. That is very confusing.
