From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.image-match: init at 1.1.2
Date: Wed, 18 Jul 2018 08:05:29 +0000
Message-ID: <43723.rc203285438@nixpkgs.nixlore.dev>
In-Reply-To: <43723.patch.627145ce0707@nixpkgs.nixlore.dev>
References: <43723@nixpkgs.nixlore.dev> <43723.patch.627145ce0707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43723#discussion_r203285438
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/image-match/default.nix b/pkgs/development/python-modules/image-match/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  propagatedBuildInputs = [
> +    scikitimage
> +    six
> +  ];
> +
> +  # ignore elasticsearch requirement due to version incompatibility
> +  installFlags = [ "--no-deps" ];
> +  doCheck = false;

include motivation for disabling tests
