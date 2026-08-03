From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fastflowlm: init at 1.0.16
Date: Mon, 03 Aug 2026 22:19:36 +0000
Message-ID: <513841.rc3708067588@nixpkgs.nixlore.dev>
In-Reply-To: <513841.patch.de5b1564c121@nixpkgs.nixlore.dev>
References: <513841@nixpkgs.nixlore.dev> <513841.patch.de5b1564c121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513841#discussion_r3708067588
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260803221936.3zuL6CGANnFM-rwKRjWSxIHbYdVZE5PfFvxtNweh4zY@z>

> diff --git a/pkgs/by-name/xr/xrt/package.nix b/pkgs/by-name/xr/xrt/package.nix
> @@ -0,0 +1,140 @@
> [...]
> +    repo = "XRT";
> +    tag = finalAttrs.version;
> +    fetchSubmodules = true;
> +    hash = "sha256-sujiSRZuIelhvUew7yeCfApAmp/Pf2+F38KO9cxI2HE=";
> +  };
> +
> +  postPatch =
> +    # Disable static aiebu utilities which require static glibc

Have we tried `glibc.static`?
