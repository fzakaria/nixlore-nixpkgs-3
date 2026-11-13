From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zingo-pc: init at 3.1.1-210
Date: Fri, 13 Nov 2026 17:30:13 +0000
Message-ID: <541239.rc4566533909@nixpkgs.nixlore.dev>
In-Reply-To: <541239.rc3789789256@nixpkgs.nixlore.dev>
References: <541239@nixpkgs.nixlore.dev> <541239.rc3789789256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541239#discussion_r4566533909
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261113173013.luCZFWHTP2vhtXJPicuX6AL-yCZGte6YFVU06689srQ@z>

> diff --git a/pkgs/by-name/zi/zingo-pc/package.nix b/pkgs/by-name/zi/zingo-pc/package.nix
> @@ -0,0 +1,192 @@
> [...]
> +  version = "2.0.18-159";
> +  tag = "zingo-pc-${version}";
> +  saplingSpendParams = fetchurl {
> +    url = "https://download.z.cash/downloads/sapling-spend.params";
> +    hash = "sha256-jkj/0jq7Ol/ZxViSBPMtnDEoWgS3gJa6QKebdWd+/BM=";
> +  };
> +  saplingOutputParams = fetchurl {
> +    url = "https://download.z.cash/downloads/sapling-output.params";

If the file is stable, it is fine, if not we might get hash mismatches over time when it gets updated.
