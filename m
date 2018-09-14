From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] quantum-espresso, siesta init packages for density functional theory calculations
Date: Fri, 14 Sep 2018 11:32:48 +0000
Message-ID: <46583.rc217682997@nixpkgs.nixlore.dev>
In-Reply-To: <46583.patch.2c7295ebe09d@nixpkgs.nixlore.dev>
References: <46583@nixpkgs.nixlore.dev> <46583.patch.2c7295ebe09d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46583#discussion_r217682997
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/chemistry/quantum-espresso/default.nix b/pkgs/applications/science/chemistry/quantum-espresso/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +        Quantum ESPRESSO is an integrated suite of Open-Source computer codes for
> +        electronic-structure calculations and materials modeling at the
> +        nanoscale. It is based on density-functional theory, plane waves, and
> +        pseudopotentials.
> +      '';
> +    homepage = https://www.quantum-espresso.org/;
> +    license = licenses.gpl2;
> +    platforms = platforms.linux;

Since the build failed on aarch64, please make it `[ "x86_64-linux" ]`. That should be the main target platform in practice anyway?
