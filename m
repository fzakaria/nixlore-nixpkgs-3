From: "ryanorendorff" <ryanorendorff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Agda cubical
Date: Tue, 19 May 2020 08:10:39 +0000
Message-ID: <76994.rc427110476@nixpkgs.nixlore.dev>
In-Reply-To: <76994.rc427103973@nixpkgs.nixlore.dev>
References: <76994@nixpkgs.nixlore.dev> <76994.rc427103973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76994#discussion_r427110476
X-GitHub-Login: ryanorendorff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/agda/cubical/default.nix b/pkgs/development/libraries/agda/cubical/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  # compiled through the make file they provide.
> +  nativeBuildInputs = [ (ghcWithPackages (self: [ ])) ];
> +  buildPhase = ''
> +    patchShebangs
> +    make
> +  '';
> +
> +  sourceDirectories = [ "." ];

Removed.
