From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hotspot: init at 1.0.0
Date: Fri, 07 Jul 2017 08:12:49 +0000
Message-ID: <27181.rc126091558@nixpkgs.nixlore.dev>
In-Reply-To: <27181.patch.b3f4673c9d35@nixpkgs.nixlore.dev>
References: <27181@nixpkgs.nixlore.dev> <27181.patch.b3f4673c9d35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27181#discussion_r126091558
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/hotspot/default.nix b/pkgs/development/tools/analysis/hotspot/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +    kitemviews
> +    libelf
> +    qtbase
> +    threadweaver
> +  ];
> +  nativeBuildInputs = [ makeQtWrapper ];
> +
> +  patchPhase = ''

`postPatch`. Try not to override default phases.
