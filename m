From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pycm: init at 2.5
Date: Tue, 07 Jan 2020 21:01:26 +0000
Message-ID: <77275.rc363948946@nixpkgs.nixlore.dev>
In-Reply-To: <77275.patch.acf107d83264@nixpkgs.nixlore.dev>
References: <77275@nixpkgs.nixlore.dev> <77275.patch.acf107d83264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77275#discussion_r363948946
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pycm/default.nix b/pkgs/development/python-modules/pycm/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  # remove a trivial dependency on the author's `art` Python ASCII art library
> +  patchPhase = ''
> +    rm pycm/__main__.py
> +    substituteInPlace setup.py --replace '=get_requires()' '=[]'
> +  '';
> +
> +  checkInputs = [ pytest ];
> +  buildInputs = [ coverage ];

It's more likely this is for `checkInputs`
