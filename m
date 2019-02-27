From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cdimgtools,perlPackages.DataHexdumper: init at 0.3, init at 3.001
Date: Wed, 27 Feb 2019 01:15:05 +0000
Message-ID: <55615.rc260558181@nixpkgs.nixlore.dev>
In-Reply-To: <55615.patch.fdca55e6fe9c@nixpkgs.nixlore.dev>
References: <55615@nixpkgs.nixlore.dev> <55615.patch.fdca55e6fe9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55615#discussion_r260558181
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/cd-dvd/cdimgtools/default.nix b/pkgs/tools/cd-dvd/cdimgtools/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  installTargets = [ "install" "install-doc" ];
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://repo.or.cz/cdimgtools.git;
> +    description = "Tools to inspect and manipulate CD/DVD optical disc images";
> +    license = licenses.gpl2;
> +    maintainers = [ maintainers.hhm ];
> +    platforms = platforms.all;

Are we sure this builds on `all` platforms?

You can maybe check what platforms other distro's build it on.
