From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keeperrl: init at alpha28
Date: Tue, 20 Aug 2019 23:18:25 +0000
Message-ID: <67076.rc315942769@nixpkgs.nixlore.dev>
In-Reply-To: <67076.rc315900480@nixpkgs.nixlore.dev>
References: <67076@nixpkgs.nixlore.dev> <67076.rc315900480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67076#discussion_r315942769
X-GitHub-Login: ghost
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

I'll use "pname" and remove "name", but will leave "assets" where it is, since it makes use of "version."
