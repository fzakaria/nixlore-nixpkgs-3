From: "pjones" <pjones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blackmagic init at 1.6.1
Date: Tue, 27 Jun 2017 19:58:32 +0000
Message-ID: <26584.rc124379291@nixpkgs.nixlore.dev>
In-Reply-To: <26584.rc124374420@nixpkgs.nixlore.dev>
References: <26584@nixpkgs.nixlore.dev> <26584.rc124374420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26584#discussion_r124379291
X-GitHub-Login: pjones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/blackmagic/default.nix b/pkgs/development/tools/misc/blackmagic/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +    gcc-arm-embedded
> +    libftdi
> +    python
> +    pythonPackages.intelhex
> +  ];
> +
> +  # installPhase is taken care of in buildPhase
> +  phases = [ "unpackPhase" "patchPhase" "buildPhase" ];

What is the proper way to disable specific phases?
