From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osmctools: 0.8.5plus1.4.0 -> 0.9
Date: Mon, 13 Jan 2020 23:29:52 +0000
Message-ID: <76573.rc366083898@nixpkgs.nixlore.dev>
In-Reply-To: <76573.patch.f03b8332841e@nixpkgs.nixlore.dev>
References: <76573@nixpkgs.nixlore.dev> <76573.patch.f03b8332841e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76573#discussion_r366083898
X-GitHub-Login: Mic92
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

Use `autoreconfHook` if possible.
