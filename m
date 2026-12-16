From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] navidromePlugins.listenbrainz-sync: init at 1.0.1
Date: Wed, 16 Dec 2026 23:04:48 +0000
Message-ID: <603119.rc4954587895@nixpkgs.nixlore.dev>
In-Reply-To: <603119.patch.cee6afa1f2a7@nixpkgs.nixlore.dev>
References: <603119@nixpkgs.nixlore.dev> <603119.patch.cee6afa1f2a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603119#discussion_r4954587895
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216230448.i2Vdrc82UsH5DPQW6oGjUFyj0d1OQzOhjVIHw8PXLL8@z>

> diff --git a/pkgs/by-name/na/navidrome/plugins/listenbrainz-sync/package.nix b/pkgs/by-name/na/navidrome/plugins/listenbrainz-sync/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +  pname = "listenbrainz-sync";
> +  bundleName = "listenbrainz-sync";
> +  version = "1.0.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "egecelikci";
> +    repo = "navidrome-listenbrainz-plugin";
> +    tag = "v${finalAttrs.version}";

Based on https://github.com/egecelikci/navidrome-listenbrainz-plugin/releases/tag/1.0.1

```suggestion
    tag = finalAttrs.version;
```
