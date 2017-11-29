From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] apt-dater: init at 1.0.3
Date: Wed, 29 Nov 2017 18:23:57 +0000
Message-ID: <32175.rc153873298@nixpkgs.nixlore.dev>
In-Reply-To: <32175.patch.caa76194854e@nixpkgs.nixlore.dev>
References: <32175@nixpkgs.nixlore.dev> <32175.patch.caa76194854e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32175#discussion_r153873298
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/apt-dater/default.nix b/pkgs/tools/package-management/apt-dater/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  postPatch = ''
> +    substituteInPlace configure.ac --replace "/usr/bin/screen" "${screen}/bin/screen"
> +  '';
> +
> +  doCheck = true;
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://www.ibh.de/apt-dater/;

I get a 404 for this URL.
