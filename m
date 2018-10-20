From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] MCFM: init at 8.2
Date: Sat, 20 Oct 2018 12:29:15 +0000
Message-ID: <48674.rc226825816@nixpkgs.nixlore.dev>
In-Reply-To: <48674.patch.493944f1a6cc@nixpkgs.nixlore.dev>
References: <48674@nixpkgs.nixlore.dev> <48674.patch.493944f1a6cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48674#discussion_r226825816
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/physics/MCFM/default.nix b/pkgs/applications/science/physics/MCFM/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +  makeFlags = [
> +    "PDFROUTINES=LHAPDF"
> +    "LHAPDFLIB=${lhapdf}/lib"
> +  ];
> +
> +  installPhase = ''
> +    mkdir -p "$out"/bin

Hooks should be run here as well.
