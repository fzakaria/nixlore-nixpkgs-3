From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pylibgen: 2.0.1 -> 2.0.2
Date: Fri, 09 Aug 2019 20:09:02 +0000
Message-ID: <66242.rc312631728@nixpkgs.nixlore.dev>
In-Reply-To: <66242.patch.cbb40892ca8e@nixpkgs.nixlore.dev>
References: <66242@nixpkgs.nixlore.dev> <66242.patch.cbb40892ca8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66242#discussion_r312631728
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pylibgen/default.nix b/pkgs/development/python-modules/pylibgen/default.nix
> @@ -1,31 +1,33 @@
> [...]
> +, pre-commit
>  }:
>  
>  buildPythonPackage rec {
>    pname = "pylibgen";
> -  version = "2.0.1";
> +  version = "2.0.2";
> +  disabled = !isPy3k;

This is a little more strict https://github.com/joshuarli/pylibgen/blob/master/setup.py#L44
