From: "bqv" <bqv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ripcord: init at 0.4.23
Date: Sun, 23 Feb 2020 22:12:55 +0000
Message-ID: <80402.rc383043456@nixpkgs.nixlore.dev>
In-Reply-To: <80402.rc382959554@nixpkgs.nixlore.dev>
References: <80402@nixpkgs.nixlore.dev> <80402.rc382959554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80402#discussion_r383043456
X-GitHub-Login: bqv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/ripcord/default.nix b/pkgs/applications/networking/instant-messengers/ripcord/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +    name = "${pname}-${version}.AppImage";
> +  };
> +
> +  fontsConf = makeFontsConf {
> +    fontDirectories = [
> +      twemoji-color-font
> +    ];
> +  };

I agree, but having spoken to the developer, he has no plans to fix this bug, because in his eyes it's a bug in the font rendering, not his code, and doesn't want to work around it. For the purposes of making it usable I think this is the best option.
