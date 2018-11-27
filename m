From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulumi: init at 0.16.2
Date: Tue, 27 Nov 2018 08:46:16 +0000
Message-ID: <49633.rc236565247@nixpkgs.nixlore.dev>
In-Reply-To: <49633.patch.08699733bbf3@nixpkgs.nixlore.dev>
References: <49633@nixpkgs.nixlore.dev> <49633.patch.08699733bbf3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49633#discussion_r236565247
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/pulumi/default.nix b/pkgs/tools/admin/pulumi/default.nix
> @@ -0,0 +1,34 @@
> +{ stdenv, fetchurl }:
> +
> +stdenv.mkDerivation rec {
> +  name = "pulumi-${version}";
> +  version = "0.16.2";
> +
> +  pulumiArchPackage = {

Putting this in the `mkDerivation` will mean potential useless rebuilds, eg. rebuilding `x86_64-linux` even if only `x86_64-darwin` changes.
