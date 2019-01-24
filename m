From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] sourcehut: init
Date: Thu, 24 Jan 2019 16:12:45 +0000
Message-ID: <54425.rc250673071@nixpkgs.nixlore.dev>
In-Reply-To: <54425.rc250643998@nixpkgs.nixlore.dev>
References: <54425@nixpkgs.nixlore.dev> <54425.rc250643998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54425#discussion_r250673071
X-GitHub-Login: eadwu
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

If I interpret this correctly, switch `buildPythonApplication` to `buildPythonPackage`, find a way to index the new `python` with the modules and then use `withPackages` in it?
