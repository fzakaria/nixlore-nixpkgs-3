From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dynomite: init at 0.6.15
Date: Sat, 24 Aug 2019 10:46:37 +0000
Message-ID: <67243.rc317353600@nixpkgs.nixlore.dev>
In-Reply-To: <67243.patch.fb177879b3dd@nixpkgs.nixlore.dev>
References: <67243@nixpkgs.nixlore.dev> <67243.patch.fb177879b3dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67243#discussion_r317353600
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/dynomite/default.nix b/pkgs/servers/dynomite/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "Netflix";
> +    repo = "dynomite";
> +    rev = "67166e3cdc194caa16843c613d2bd9a0e86e86d3";
> +    sha256 = "1lk6hrkad4zpfjvmn5hskzfr748zp7ccwqbhy46skw5hvsy2fa68";
> +  };
> +
> +  buildInputs = [ autoreconfHook git libressl ];

`autoreconfHook` belongs in `nativeBuildInputs` since it is only used to build the package.

What is `git` used for?
