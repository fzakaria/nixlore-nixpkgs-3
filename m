From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wolf-spectrum: init at 1.0.0
Date: Wed, 20 Jan 2021 15:24:03 +0000
Message-ID: <83579.rc561049929@nixpkgs.nixlore.dev>
In-Reply-To: <83579.patch.eeab23f7aff1@nixpkgs.nixlore.dev>
References: <83579@nixpkgs.nixlore.dev> <83579.patch.eeab23f7aff1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83579#discussion_r561049929
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/wolf-spectrum/default.nix b/pkgs/applications/audio/wolf-spectrum/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +    patchShebangs ./dpf/utils/generate-ttl.sh
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p $out/lib/lv2
> +    #mkdir -p $out/lib/dssi
> +    mkdir -p $out/lib/vst
> +    mkdir -p $out/bin/

```suggestion
    mkdir -p $out/lib/lv2 $out/lib/vst $out/bin/
```
