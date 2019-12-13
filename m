From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xrdp: enable vsock connections
Date: Fri, 13 Dec 2019 04:49:40 +0000
Message-ID: <75581.rc357484380@nixpkgs.nixlore.dev>
In-Reply-To: <75581.patch.4b29020758ef@nixpkgs.nixlore.dev>
References: <75581@nixpkgs.nixlore.dev> <75581.patch.4b29020758ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75581#discussion_r357484380
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/xrdp.nix b/nixos/modules/services/networking/xrdp.nix
> @@ -32,7 +32,13 @@ let
> [...]
> -  '';
> +  '' + optionalString cfg.vsock ''
> +    substituteInPlace $out/xrdp.ini \
> +      --replace "use_vsock=false" "use_vsock=true" \
> +      --replace "security_layer=negotiate" "security_layer=rdp" \
> +      --replace "crypt_level=high" "crypt_level=none" \
> +      --replace "bitmap_compression=true" "bitmap_compression=false"
> +  '');

```suggestion
  '';
```
