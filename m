From: "sjmackenzie" <sjmackenzie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zcash: init at 1.0.0
Date: Fri, 28 Oct 2016 17:56:47 +0000
Message-ID: <19944.rc85579444@nixpkgs.nixlore.dev>
In-Reply-To: <19944.rc85547336@nixpkgs.nixlore.dev>
References: <19944@nixpkgs.nixlore.dev> <19944.rc85547336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19944#discussion_r85579444
X-GitHub-Login: sjmackenzie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/altcoins/zcash/default.nix b/pkgs/applications/altcoins/zcash/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +
> +let snark = callPackage ./snark { };
> +in
> +with stdenv.lib;
> +stdenv.mkDerivation rec{
> +
> +  name = "zcash" + (toString (optional (!withGui) "d")) + "-" + version;
> +  version = "v1.0.0-rc4";

interesting, because I removed it, and it didn't build. How very strange.
