From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glide-browser: init
Date: Sun, 19 Apr 2026 19:48:17 +0000
Message-ID: <447604.rc3107406138@nixpkgs.nixlore.dev>
In-Reply-To: <447604.patch.9af986d5defb@nixpkgs.nixlore.dev>
References: <447604@nixpkgs.nixlore.dev> <447604.patch.9af986d5defb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447604#discussion_r3107406138
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260419194817.d3BNCx-9mz2Yxa2hNgIoc6uuRxJeIvh2yL0tXpAuPVA@z>

> diff --git a/pkgs/by-name/gl/glide-browser/package.nix b/pkgs/by-name/gl/glide-browser/package.nix
> @@ -0,0 +1,144 @@
> [...]
> +      tag = glideVersion;
> +      hash = "sha256-dA1AuioaVligJNSmYSi8KjKYPK5qkRjMvbp2HztPepA=";
> +    };
> +
> +    postUnpack = ''
> +      mkdir -p source/engine
> +      # note: the firefox tar unpacks to firefox-$version/
> +      tar xf ${firefoxSrc} --strip-components=1 -C source/engine

Probably should just inline `firefoxSrc` since you are only using the binding once.
