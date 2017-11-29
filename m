From: "enko" <enko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] apt-dater: init at 1.0.3
Date: Wed, 29 Nov 2017 19:09:54 +0000
Message-ID: <32175.rc153885670@nixpkgs.nixlore.dev>
In-Reply-To: <32175.rc153873298@nixpkgs.nixlore.dev>
References: <32175@nixpkgs.nixlore.dev> <32175.rc153873298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32175#discussion_r153885670
X-GitHub-Login: enko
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

I will change the url to the github repo for now, till the issue is fixed.
