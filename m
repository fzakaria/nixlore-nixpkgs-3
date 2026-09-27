From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ds4: init at 0-unstable-2026-09-16
Date: Sun, 27 Sep 2026 13:59:46 +0000
Message-ID: <565378.rc4115612617@nixpkgs.nixlore.dev>
In-Reply-To: <565378.patch.eb3790c727d2@nixpkgs.nixlore.dev>
References: <565378@nixpkgs.nixlore.dev> <565378.patch.eb3790c727d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565378#discussion_r4115612617
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260927135946.9hFPy7PZ15Zfj6RsjsKRADJCa3-cgkMR4wqbRQuaYVE@z>

> diff --git a/pkgs/by-name/ds/ds4/package.nix b/pkgs/by-name/ds/ds4/package.nix
> @@ -0,0 +1,215 @@
> [...]
> +    wrapProgram "$out/bin/ds4-download-model" \
> +      --prefix PATH : ${
> +        lib.makeBinPath [
> +          curl
> +          pythonEnv
> +        ]
> +      } \
> +      --set-default SSL_CERT_FILE ${cacert}/etc/ssl/certs/ca-bundle.crt

```suggestion
     }
```
if people do not have a working ca bundle, than a lot is broken for them
