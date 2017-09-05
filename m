From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/59] Python: several fixes (2)
Date: Tue, 05 Sep 2017 10:21:10 +0000
Message-ID: <29009.rc136948763@nixpkgs.nixlore.dev>
In-Reply-To: <29009.rc136946588@nixpkgs.nixlore.dev>
References: <29009@nixpkgs.nixlore.dev> <29009.rc136946588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29009#discussion_r136948763
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/urllib3/default.nix b/pkgs/development/python-modules/urllib3/default.nix
> @@ -22,11 +23,12 @@ buildPythonPackage rec {
>  
>    doCheck = false;
>  
> -  buildInputs = [ coverage tornado mock nose psutil pysocks ];
> +  buildInputs = [ pytest mock tornado ];
> +  propagatedBuildInputs = [ pyopenssl cryptography idna certifi ipaddress pysocks ];

That's indeed a bigger issue. Would be nice to see a RFC on how we are going to handle certificates. I think some choices were made but they're not documented.
