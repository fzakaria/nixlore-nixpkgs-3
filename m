From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] home-assistant: init at 0.62.1
Date: Tue, 23 Jan 2018 16:40:07 +0000
Message-ID: <34188.rc163302994@nixpkgs.nixlore.dev>
In-Reply-To: <34188.rc163294094@nixpkgs.nixlore.dev>
References: <34188@nixpkgs.nixlore.dev> <34188.rc163294094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34188#discussion_r163302994
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +        version = "0.18.0";
> +        src = oldAttrs.src.override {
> +          inherit version;
> +          sha256 = "11j8symkxh0ngvpddqpj85qmk6p70p20jca3alxc181gk3vx785s";
> +        };
> +      });
> +      aiohttp = super.aiohttp.overridePythonAttrs (oldAttrs: rec {
> +        name = "${oldAttrs.pname}-${version}";

`aiohttp` still had a name attribute. I've removed it now.
