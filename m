From: "jhhuh" <jhhuh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cligh : init at 0.3, pyGithub : init at 1.32, python-jose : init at 1.3.2
Date: Wed, 15 Mar 2017 13:56:59 +0000
Message-ID: <23914.rc106170373@nixpkgs.nixlore.dev>
In-Reply-To: <23914.rc106139461@nixpkgs.nixlore.dev>
References: <23914@nixpkgs.nixlore.dev> <23914.rc106139461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23914#discussion_r106170373
X-GitHub-Login: jhhuh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/github/cligh/default.nix b/pkgs/development/tools/github/cligh/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +buildPythonPackage rec {
> +  name = "cligh-${version}";
> +  version = "0.3";
> +  
> +  namePrefix = "";
> + 
> +  src = fetchurl {
> +    url = "https://github.com/CMB/cligh/archive/v${version}.tar.gz";

OK. I changed it to fetchFromGiHub. I thought the release archive versions may have different contents so fetchurl was used, but now I see their release archives seem to have the same content as in the git repos.
