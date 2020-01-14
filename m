From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osmctools: 0.8.5plus1.4.0 -> 0.9
Date: Tue, 14 Jan 2020 06:26:14 +0000
Message-ID: <76573.rc366168956@nixpkgs.nixlore.dev>
In-Reply-To: <76573.rc366083898@nixpkgs.nixlore.dev>
References: <76573@nixpkgs.nixlore.dev> <76573.rc366083898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76573#discussion_r366168956
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/osmctools/default.nix b/pkgs/applications/misc/osmctools/default.nix
> @@ -1,46 +1,31 @@
> [...]
> -  '';
> -
> -  installPhase = ''
> -    mkdir -p $out/bin
> -    mv osmconvert $out/bin
> -    mv osmfilter $out/bin
> +  preConfigure = ''
> +    autoreconf --install

Fixed.
