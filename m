From: "davlum" <davlum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avro-tools: init at 1.9.0
Date: Sat, 13 Jul 2019 15:00:50 +0000
Message-ID: <64681.rc303208201@nixpkgs.nixlore.dev>
In-Reply-To: <64681.rc303171018@nixpkgs.nixlore.dev>
References: <64681@nixpkgs.nixlore.dev> <64681.rc303171018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64681#discussion_r303208201
X-GitHub-Login: davlum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/avro-tools/default.nix b/pkgs/development/tools/avro-tools/default.nix
> @@ -0,0 +1,33 @@
> +{ stdenv, fetchurl, makeWrapper, jre, lib }:
> +
> +stdenv.mkDerivation rec {
> +  version = "1.9.0";
> +  name = "avro-tools-${version}";
> +
> +  src = fetchurl {
> +    url = "https://apache.claz.org/avro/avro-${version}/java/avro-tools-${version}.jar";

Resolved! Stayed with fetchurl for minimum friction.
