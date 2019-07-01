From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] helix-cli: init at 2018.1.1705517
Date: Mon, 01 Jul 2019 02:41:25 +0000
Message-ID: <48091.rc298866866@nixpkgs.nixlore.dev>
In-Reply-To: <48091.patch.56faea6e2739@nixpkgs.nixlore.dev>
References: <48091@nixpkgs.nixlore.dev> <48091.patch.56faea6e2739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48091#discussion_r298866866
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/helix-cli/default.nix b/pkgs/applications/version-management/helix-cli/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  src = fetchurl {
> +    url = "https://cdist2.perforce.com/perforce/r18.1/bin.linux26x86_64/p4";
> +    sha256 = "770c38fbd3726bd11abfd450900d492b41b5bd6049703a063fca20d1a70ecdc6";
> +  };
> +
> +  dontBuild = true;
> +  phases = [ "installPhase" ];

We want to deprecate explicitly setting phases.

```suggestion
```

This might cause an issue building so feel free to paste it.
