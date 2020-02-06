From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: gettext: refactor and split in multiple packages
Date: Thu, 06 Feb 2020 16:29:06 +0000
Message-ID: <79171.rc375942026@nixpkgs.nixlore.dev>
In-Reply-To: <79171.patch.539417ba74dc@nixpkgs.nixlore.dev>
References: <79171@nixpkgs.nixlore.dev> <79171.patch.539417ba74dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79171#discussion_r375942026
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/gettext-tools/default.nix b/pkgs/development/tools/gettext-tools/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "gettext-tools";
> +  inherit (common) version src;
> +
> +  sourceRoot = "${common.pname}-${common.version}/${pname}/";
> +
> +  patches = [
> +    ./gettext.git-2336451ed68d91ff4b5ae1acbc1eca30e47a86a9.patch

Could you add a brief comment explaining the necessity and linking to the source?
