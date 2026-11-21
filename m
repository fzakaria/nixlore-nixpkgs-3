From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rhine-music: init at 1.3.25
Date: Sat, 21 Nov 2026 11:25:05 +0000
Message-ID: <587941.rc4652220562@nixpkgs.nixlore.dev>
In-Reply-To: <587941.patch.1769f07c087b@nixpkgs.nixlore.dev>
References: <587941@nixpkgs.nixlore.dev> <587941.patch.1769f07c087b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587941#discussion_r4652220562
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261121112505.WR5W_-dRRxOmwDK9vlOaYD_fZmI5AKX2gUWQWXiGVF8@z>

> diff --git a/pkgs/by-name/rh/rhine-music/package.nix b/pkgs/by-name/rh/rhine-music/package.nix
> @@ -0,0 +1,156 @@
> [...]
> +  __structuredAttrs = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "MikeQu223";
> +    repo = "Rhine-Music-Database";
> +    rev = "f1eee7637690192bc87d1c84ce2962f605ce429f";
> +    hash = "sha256-hYo8zW0caMTJRyFREq+0gGrHMQ6sO58jkg65mLnyc/Q=";
> +  };

Upstream has tagged releases (`v1.3.25`, haha), so let's package the latest release instead of an `-unstable-` snapshot and use `tag` instead of `rev`:

```suggestion
  version = "1.3.25";

  __structuredAttrs = true;

  src = fetchFromGitHub {
    owner = "MikeQu223";
    repo = "Rhine-Music-Database";
    tag = "v${finalAttrs.version}";
    hash = "...";
  };
```
