From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neon-cli: init at 9.13.0
Date: Sun, 22 Nov 2026 13:08:23 +0000
Message-ID: <553137.rc4658228560@nixpkgs.nixlore.dev>
In-Reply-To: <553137.patch.404983d22bcc@nixpkgs.nixlore.dev>
References: <553137@nixpkgs.nixlore.dev> <553137.patch.404983d22bcc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553137#discussion_r4658228560
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261122130823.2q6KZvwfT7UiOo1WAIVMiQ6lc6Q1Hr9gebGMhVTfh-g@z>

> diff --git a/pkgs/by-name/ne/neon-cli/package.nix b/pkgs/by-name/ne/neon-cli/package.nix
> @@ -0,0 +1,88 @@
> [...]
> +        fetchurl {
> +          url = "https://registry.npmjs.org/neon/-/neon-${finalAttrs.version}.tgz";
> +          hash = "sha256-LJg1/v/Wfit1ITtLr9SRGn3a9SgkJIWWR5rK3Dj24OY=";
> +        }
> +      } -C $out --strip-components=1
> +      cp ${./package-lock.json} $out/package-lock.json
> +    '';
> +  };

You want to use the fetchurl with postFetch instead
