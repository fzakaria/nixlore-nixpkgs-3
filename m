From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [18.09] dub: Fix package build
Date: Tue, 15 Jan 2019 20:34:49 +0000
Message-ID: <53940.rc248052567@nixpkgs.nixlore.dev>
In-Reply-To: <53940.patch.4b08662e74ba@nixpkgs.nixlore.dev>
References: <53940@nixpkgs.nixlore.dev> <53940.patch.4b08662e74ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53940#discussion_r248052567
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/dub/default.nix b/pkgs/development/tools/build-managers/dub/default.nix
> @@ -24,6 +24,15 @@ let
>      postPatch = ''
>          substituteInPlace test/fetchzip.sh \
>              --replace "dub remove" "\"${dubvar}\" remove"
> +
> +        substituteInPlace test/interactive-remove.sh \

Maybe you could just apply https://github.com/dlang/dub/commit/2045a9512229cd85d20b89717e3b534c375578fa.diff

Otherwise you can combine these:
```bash
substituteInPlace test/interactive-remove.sh \
  --replace "0.9.20" "1.9.0" \
  --replace "0.9.21" "1.10.0" \
  --replace "select.*0\.9\.20.*0\.9\.21.*" "select.*1\.9\.0.*1\.10\.0.*"
```
