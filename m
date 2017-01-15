From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Couchpotato: init at 3.0.1 + couchpotato module
Date: Sun, 15 Jan 2017 15:51:11 +0000
Message-ID: <21907.rc96140594@nixpkgs.nixlore.dev>
In-Reply-To: <21907.r16716866@nixpkgs.nixlore.dev>
References: <21907@nixpkgs.nixlore.dev> <21907.r16716866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21907#discussion_r96140594
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -1178,6 +1178,45 @@ in {
> [...]
> +
> +    phases = [ "unpackPhase" "patchPhase" "installPhase" "postInstall" ];
> +
> +    postPatch = ''
> +      substituteInPlace CouchPotato.py --replace "dirname(os.path.abspath(__file__))" "os.path.join(dirname(os.path.abspath(__file__)), '../${python.sitePackages}')"
> +    '';
> +
> +    installPhase = ''

you're making a proper package out of it. That's good. I wish upstream would do that as well.
