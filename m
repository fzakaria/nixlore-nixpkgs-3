From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Make python{2,3} version explicit
Date: Sun, 05 Aug 2018 15:00:32 +0000
Message-ID: <44446.rc207739334@nixpkgs.nixlore.dev>
In-Reply-To: <44446.rc207705676@nixpkgs.nixlore.dev>
References: <44446@nixpkgs.nixlore.dev> <44446.rc207705676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44446#discussion_r207739334
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/robotsuite/default.nix b/pkgs/development/python-modules/robotsuite/default.nix
> @@ -10,7 +15,13 @@ buildPythonPackage rec {
>    };
>  
>    buildInputs = [ unittest2 ];
> -  propagatedBuildInputs = [ robotframework lxml ];
> +  propagatedBuildInputs = [ robotframework lxml ]
> +    ++ stdenv.lib.optional isPy3k robotframework-python3;

Ok, done.
