From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ovsx: init at 1.4.0
Date: Fri, 20 Nov 2026 16:15:51 +0000
Message-ID: <573130.rc4644806741@nixpkgs.nixlore.dev>
In-Reply-To: <573130.patch.1fadbb8ba83d@nixpkgs.nixlore.dev>
References: <573130@nixpkgs.nixlore.dev> <573130.patch.1fadbb8ba83d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573130#discussion_r4644806741
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261120161551.5qA1CcL9Cv7CcA5fCwTS_E-_Zxv-ESBKfiu-RgSRzRI@z>

> diff --git a/pkgs/by-name/ov/ovsx/package.nix b/pkgs/by-name/ov/ovsx/package.nix
> @@ -0,0 +1,85 @@
> [...]
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p $out/lib/ovsx
> +    cp -r bin $out/lib/ovsx
> +    cp -r lib $out/lib/ovsx
> +    cp -r package.json $out/lib/ovsx
> +    cp -r node_modules $out/lib/ovsx

Should and can we prune dev dependencies?
