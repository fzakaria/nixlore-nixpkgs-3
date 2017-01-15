From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] h2: init at 1.4.193
Date: Sun, 15 Jan 2017 00:33:56 +0000
Message-ID: <21893.rc96127479@nixpkgs.nixlore.dev>
In-Reply-To: <21893.patch.3da0f4726331@nixpkgs.nixlore.dev>
References: <21893@nixpkgs.nixlore.dev> <21893.patch.3da0f4726331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21893#discussion_r96127479
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/h2/default.nix b/pkgs/servers/h2/default.nix
> @@ -0,0 +1,46 @@
> +{ stdenv, fetchurl, jre, makeWrapper, unzip }:
> +stdenv.mkDerivation rec {
> +  name = "h2-${version}";
> +
> +  version = "1.4.193";
> +
> +  src = fetchurl {

`fetchzip`  can be used instead of `fetchurl`. This would make `unpackPhase` and `unzip` unnecessary.
