From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Autorecon: init at 0-unstable-2025-11-16
Date: Sat, 29 Aug 2026 15:39:56 +0000
Message-ID: <525356.rc3886974896@nixpkgs.nixlore.dev>
In-Reply-To: <525356.patch.491d2eb7a45c@nixpkgs.nixlore.dev>
References: <525356@nixpkgs.nixlore.dev> <525356.patch.491d2eb7a45c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525356#discussion_r3886974896
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260829153956.9s5a_ZsQzXEQQOEwyxTE2IqIyqcKXGuLl6EfAIPb4Yo@z>

> diff --git a/pkgs/by-name/au/autorecon/package.nix b/pkgs/by-name/au/autorecon/package.nix
> @@ -0,0 +1,92 @@
> [...]
> +    substituteInPlace autorecon/global.toml \
> +      --replace-fail "/usr/share/seclists" "${seclists}/share/wordlists/seclists"
> +
> +    substituteInPlace autorecon/config.toml \
> +      --replace-fail "/usr/share/seclists" "${seclists}/share/wordlists/seclists"
> +
> +    substituteInPlace autorecon/default-plugins/*.py \
> +      --replace-quiet "/usr/share/seclists" "${seclists}/share/wordlists/seclists"

```suggestion
    substituteInPlace autorecon/global.toml autorecon/config.toml \
      --replace-fail "/usr/share/seclists" "${seclists}/share/wordlists/seclists"

    substituteInPlace autorecon/default-plugins/*.py \
      --replace-quiet "/usr/share/seclists" "${seclists}/share/wordlists/seclists"
```
