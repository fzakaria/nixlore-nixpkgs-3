From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.magic-wormhole: 0.10.4 -> 0.10.5
Date: Mon, 19 Feb 2018 16:22:21 +0000
Message-ID: <35175.rc169121590@nixpkgs.nixlore.dev>
In-Reply-To: <35175.patch.bc25df287a4c@nixpkgs.nixlore.dev>
References: <35175@nixpkgs.nixlore.dev> <35175.patch.bc25df287a4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35175#discussion_r169121590
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/magic-wormhole/default.nix b/pkgs/development/python-modules/magic-wormhole/default.nix
> @@ -2,37 +2,38 @@
> [...]
>      sha256 = "9558ea1f3551e535deec3462cd5c8391cb32ebb12ecd8b40b36861dbee4917ee";
>    };
>  
> -  checkInputs = [ mock ];
> +  checkInputs = [ mock magic-wormhole-transit-relay ];
>    buildInputs = [ nettools glibcLocales ];
> -  propagatedBuildInputs = [ autobahn cffi click hkdf pynacl spake2 tqdm ipaddress humanize pyopenssl service-identity txtorcon ];
> +  propagatedBuildInputs = [ spake2 pynacl six attrs twisted autobahn automat hkdf tqdm click humanize ipaddress txtorcon ];

Sorry that I changed the order so much. I just wanted the dependency to be in the same order as in `setup.py`.
