From: "contrun" <contrun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] koreader: init at 2020.09
Date: Tue, 13 Oct 2020 16:34:10 +0000
Message-ID: <86894.rc504096723@nixpkgs.nixlore.dev>
In-Reply-To: <86894.rc503661187@nixpkgs.nixlore.dev>
References: <86894@nixpkgs.nixlore.dev> <86894.rc503661187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86894#discussion_r504096723
X-GitHub-Login: contrun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/koreader/default.nix b/pkgs/applications/misc/koreader/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +  buildInputs = [ luajit gtk3-x11 SDL2 glib ];
> +  unpackCmd = "dpkg-deb -x ${src} .";
> +
> +  dontConfigure = true;
> +  dontBuild = true;
> +
> +  installPhase = ''
> +    mkdir -p $out

I have pushed some updates. For now, please review it here. If that is desirable, I will make a new pr.
