From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gogui: init at 1.4.9
Date: Sun, 20 Nov 2016 14:29:44 +0000
Message-ID: <20571.rc88802772@nixpkgs.nixlore.dev>
In-Reply-To: <20571.patch.2e100a3e10e6@nixpkgs.nixlore.dev>
References: <20571@nixpkgs.nixlore.dev> <20571.patch.2e100a3e10e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20571#discussion_r88802772
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/gogui/default.nix b/pkgs/games/gogui/default.nix
> @@ -0,0 +1,25 @@
> +{ fetchurl, stdenv, openjdk, unzip, makeWrapper }:
> +
> +stdenv.mkDerivation {
> +  name = "gogui-1.4.9";
> +  buildInputs = [ unzip makeWrapper ];
> +  src = fetchurl {
> +    url = "http://pilotfiber.dl.sourceforge.net/project/gogui/gogui/1.4.9/gogui-1.4.9.zip";

Consider factoring out `version` for easier updating.
