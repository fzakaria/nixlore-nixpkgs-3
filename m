From: "servalcatty" <servalcatty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] v2ray: init at 4.21.3
Date: Wed, 02 Oct 2019 19:58:41 +0000
Message-ID: <66089.rc330742449@nixpkgs.nixlore.dev>
In-Reply-To: <66089.rc330740990@nixpkgs.nixlore.dev>
References: <66089@nixpkgs.nixlore.dev> <66089.rc330740990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66089#discussion_r330742449
X-GitHub-Login: servalcatty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/v2ray/generic.nix b/pkgs/tools/networking/v2ray/generic.nix
> @@ -0,0 +1,53 @@
> [...]
> +    '';
> +
> +    installPhase = ''
> +      install -Dm755 v2ray v2ctl -t $bin/bin
> +    '';
> +  };
> +
> +in runCommand "v2ray-${version}" {

I make this separated to avoid rebuilding the core when assets updated. Assets are data files (like builtin plugins) and I think they should more extensible.
