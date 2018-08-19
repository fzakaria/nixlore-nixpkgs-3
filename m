From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fusiondirectory: Init at 1.2.3
Date: Sun, 19 Aug 2018 10:24:06 +0000
Message-ID: <44629.rc211098547@nixpkgs.nixlore.dev>
In-Reply-To: <44629.patch.66a59735e0d6@nixpkgs.nixlore.dev>
References: <44629@nixpkgs.nixlore.dev> <44629.patch.66a59735e0d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44629#discussion_r211098547
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/fusiondirectory/default.nix b/pkgs/servers/fusiondirectory/default.nix
> @@ -0,0 +1,129 @@
> [...]
> +    (fetchurl {
> +      url = "https://repos.fusiondirectory.org/sources/fusiondirectory/fusiondirectory-plugins-${version}.tar.gz";
> +      sha256 = "02n2wsp0dljw54wdd38yn0214v7kf218iaz0z9qw8ia1x0ffilnb";
> +    })
> +  ];
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +  phases = [ "unpackPhase" "patchPhase" "installPhase" ];

It is generally more robust to disable problematic phases rather than explicitly listing phases.  Might not matter for this package specifically, but missing important phases is a source of bugs.
