From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.magic-wormhole: 0.10.4 -> 0.10.5
Date: Mon, 19 Feb 2018 16:26:15 +0000
Message-ID: <35175.rc169122581@nixpkgs.nixlore.dev>
In-Reply-To: <35175.rc169121590@nixpkgs.nixlore.dev>
References: <35175@nixpkgs.nixlore.dev> <35175.rc169121590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35175#discussion_r169122581
X-GitHub-Login: asymmetric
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

Thanks for the info. In general though, I think it's a much better idea to have these comments in the commit messages, so that people could find out without having to find this PR.
