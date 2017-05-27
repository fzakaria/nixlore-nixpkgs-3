From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wine: reorganize packages
Date: Sat, 27 May 2017 11:36:25 +0000
Message-ID: <26152.rc118819147@nixpkgs.nixlore.dev>
In-Reply-To: <26152.rc118819083@nixpkgs.nixlore.dev>
References: <26152@nixpkgs.nixlore.dev> <26152.rc118819083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26152#discussion_r118819147
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -18640,49 +18640,57 @@ with pkgs;
> [...]
> +      saneSupport = true;
> +      pulseaudioSupport = config.pulseaudio or stdenv.isLinux;
> +      udevSupport = true;
> +      xineramaSupport = true;
> +      xmlSupport = true;
> +    };
> +
> +    full = base.override {

@Mic92 Hm, why not indeed since it's "full".
