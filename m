From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keeperrl: init at alpha28
Date: Tue, 20 Aug 2019 21:01:50 +0000
Message-ID: <67076.rc315901554@nixpkgs.nixlore.dev>
In-Reply-To: <67076.patch.7823a68d2a96@nixpkgs.nixlore.dev>
References: <67076@nixpkgs.nixlore.dev> <67076.patch.7823a68d2a96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67076#discussion_r315901554
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/keeperrl/default.nix b/pkgs/games/keeperrl/default.nix
> @@ -0,0 +1,81 @@
> [...]
> +      "nix-prefetch-url file://\$PWD/${name}".
> +    '';
> +    sha256 = "0115pxdzdyma2vicxgr0j21pp82gxdyrlj090s8ihp0b50f0nk53";
> +  } else null;
> +
> +  sourceRoot = "source";
> +
> +  srcs = [free-src] ++ lists.optional unfree_assets assets;

Small style point: it would be nice if the spacing around brackets was consistent throughout. So here should be `[ free-src ]`
