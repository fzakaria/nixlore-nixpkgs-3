From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.testfixtures: 6.2.0 -> 6.3.0
Date: Mon, 03 Dec 2018 10:34:20 +0000
Message-ID: <51430.rc238215482@nixpkgs.nixlore.dev>
In-Reply-To: <51430.patch.ae32c1e4361b@nixpkgs.nixlore.dev>
References: <51430@nixpkgs.nixlore.dev> <51430.patch.ae32c1e4361b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51430#discussion_r238215482
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/testfixtures/default.nix b/pkgs/development/python-modules/testfixtures/default.nix
> @@ -1,23 +1,32 @@
> [...]
> -    sha256 = "7e4df89a8bf8b8905464160f08aff131a36f0b33654fe4f9e4387afe546eae25";
> +    sha256 = "1x16xkw483nb1ngv74s7lgaj514pb1ldklal7kb7iwqbxcgnrh2k";
>    };
>  
> -  checkInputs = [ mock manuel pytest sybil zope_component ];
> +  checkInputs = [ pytest mock sybil zope_component ];
> +
> +  patches = [

Please add a comment with information like:

* why it's needed
* if/when it should be dropped
