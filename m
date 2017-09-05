From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/59] Python: several fixes (2)
Date: Tue, 05 Sep 2017 10:10:54 +0000
Message-ID: <29009.rc136946588@nixpkgs.nixlore.dev>
In-Reply-To: <29009.patch.4c183f4b42a6@nixpkgs.nixlore.dev>
References: <29009@nixpkgs.nixlore.dev> <29009.patch.4c183f4b42a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29009#discussion_r136946588
X-GitHub-Login: Mic92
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

Archlinux seems to have banned `certifi` from their core repos as it introduces a new ssl trust store.
(But this is just an unrelated issue)
