From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] sourcehut: init
Date: Thu, 24 Jan 2019 16:38:33 +0000
Message-ID: <54425.rc250684293@nixpkgs.nixlore.dev>
In-Reply-To: <54425.rc250643998@nixpkgs.nixlore.dev>
References: <54425@nixpkgs.nixlore.dev> <54425.rc250643998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54425#discussion_r250684293
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/sr-ht/default.nix b/pkgs/applications/version-management/sr-ht/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +        version = "2.10.6";
> +
> +        src = oldAttrs.src.override {
> +          inherit version;
> +          sha256 = "03vcgklykny0g0wpvqmy8p6azi2s078317wgb2xjv5m2rs9sjb52";
> +        };
> +      });
> +    };

All of them? I had the impression only core and meta would ever be used as modules. And no, I really don't think there's any use in having them in `python-packages.nix`.
