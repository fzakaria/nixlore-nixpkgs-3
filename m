From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glide-browser: init
Date: Tue, 24 Mar 2026 21:35:44 +0000
Message-ID: <447604.rc2984416243@nixpkgs.nixlore.dev>
In-Reply-To: <447604.patch.9af986d5defb@nixpkgs.nixlore.dev>
References: <447604@nixpkgs.nixlore.dev> <447604.patch.9af986d5defb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447604#discussion_r2984416243
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260324213544.IVb50CjEtjyHwx1igjDBZV0I9C3_H8Aehpn_R8O5nww@z>

> diff --git a/pkgs/by-name/gl/glide-browser/package.nix b/pkgs/by-name/gl/glide-browser/package.nix
> @@ -0,0 +1,144 @@
> [...]
> +
> +    buildPhase = ''
> +      runHook preBuild
> +
> +      # replace dprint with a no-op script as it's just used for formatting a
> +      # generated .d.ts file, which is not worth adding it as a dependency for
> +      rm node_modules/.bin/dprint
> +      echo '#!/bin/sh' > node_modules/.bin/dprint

```suggestion
      printf "#!/usr/bin/env sh" >node_modules/.bin/dprint
```
