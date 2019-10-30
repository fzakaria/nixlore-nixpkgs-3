From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Tifffile
Date: Wed, 30 Oct 2019 15:38:14 +0000
Message-ID: <62755.rc340694165@nixpkgs.nixlore.dev>
In-Reply-To: <62755.rc340662085@nixpkgs.nixlore.dev>
References: <62755@nixpkgs.nixlore.dev> <62755.rc340662085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62755#discussion_r340694165
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tifffile/default.nix b/pkgs/development/python-modules/tifffile/default.nix
> @@ -22,12 +23,12 @@ buildPythonPackage rec {
>      pytest
>    '';
>  
> -  propagatedBuildInputs = [ numpy ]
> +  propagatedBuildInputs = [ numpy imagecodecs-lite ]
>      ++ lib.optional isPy27 [ futures enum34 pathlib ];

please leave it in for now. It's not unlikely that someone would choose to re-add Python 2 support.
