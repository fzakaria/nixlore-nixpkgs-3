From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] karere: 3.1.1 -> 4.7.1
Date: Tue, 24 Nov 2026 16:28:38 +0000
Message-ID: <592630.rc4683167337@nixpkgs.nixlore.dev>
In-Reply-To: <592630.patch.cadad4263b30@nixpkgs.nixlore.dev>
References: <592630@nixpkgs.nixlore.dev> <592630.patch.cadad4263b30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592630#discussion_r4683167337
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261124162838.TnhOmxvS_7Kn3iLO8wXs8ioZT63DCNhB2oGZuoh6iWY@z>

> diff --git a/pkgs/by-name/ka/karere/package.nix b/pkgs/by-name/ka/karere/package.nix
> @@ -12,30 +13,87 @@
> [...]
> +        };
> +      };
> +
> +      # Flat layout with archive.json, as cef-dll-sys expects in CEF_PATH. CEF
> +      # looks up its resources next to libcef.so.
> +      postInstall = ''
> +        find $out -mindepth 1 -delete
> +        mv Release/* Resources/* include $out/

https://github.com/flathub/io.github.tobagin.karere/blob/f5d69e96e929df75b2cdf74495c64445c09cba12/io.github.tobagin.karere.yml#L56-L59
