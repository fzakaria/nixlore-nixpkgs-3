From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.sumo: init at 1.0.9 ( And other packages that sumo depends on)
Date: Thu, 12 Jul 2018 06:57:39 +0000
Message-ID: <43260.rc201927153@nixpkgs.nixlore.dev>
In-Reply-To: <43260.patch.1e1cf4f18cc8@nixpkgs.nixlore.dev>
References: <43260@nixpkgs.nixlore.dev> <43260.patch.1e1cf4f18cc8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43260#discussion_r201927153
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/phonopy/default.nix b/pkgs/development/python-modules/phonopy/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  checkPhase = ''
> +    cd test/phonopy
> +    ${python.interpreter} -m unittest discover -b
> +    cd ../..
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Phonopy is an open source package for phonon calculations at harmonic and quasi-harmonic levels.";

https://nixos.org/nixpkgs/manual/#sec-standard-meta-attributes
