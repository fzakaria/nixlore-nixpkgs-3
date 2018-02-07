From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libinput-gestures: init at 2.32
Date: Wed, 07 Feb 2018 09:57:31 +0000
Message-ID: <34687.rc166567659@nixpkgs.nixlore.dev>
In-Reply-To: <34687.patch.cf5a17ed96a1@nixpkgs.nixlore.dev>
References: <34687@nixpkgs.nixlore.dev> <34687.patch.cf5a17ed96a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34687#discussion_r166567659
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/libinput-gestures/default.nix b/pkgs/tools/inputmethods/libinput-gestures/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "bulletmark";
> +    repo = "libinput-gestures";
> +    rev = version;
> +    sha256 = "1by6sabx0s8sd9w5675gc26q7yccxnxxsjg4dqlb6nbs0vcg81s7";
> +  };
> +
> +  buildInputs = [ bash fakeroot makeWrapper ];

These should be ```nativeBuildInputs``` (and ```bash``` should go ref the comment above)
