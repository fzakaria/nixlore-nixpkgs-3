From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nifskope: 2.0.dev7 -> 2.0.dev11-20251031, switch to fo76utils fork
Date: Wed, 23 Dec 2026 15:10:52 +0000
Message-ID: <460706.rc5034450337@nixpkgs.nixlore.dev>
In-Reply-To: <460706.patch.c1591e6ec310@nixpkgs.nixlore.dev>
References: <460706@nixpkgs.nixlore.dev> <460706.patch.c1591e6ec310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460706#discussion_r5034450337
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/nifskope/default.nix b/pkgs/tools/graphics/nifskope/default.nix
> @@ -79,9 +64,9 @@ stdenv.mkDerivation {
> [...]
>    meta = with lib; {
> -    homepage = "https://github.com/niftools/nifskope";
> +    homepage = "https://github.com/fo76utils/nifskope";
>      description = "Tool for analyzing and editing NetImmerse/Gamebryo '*.nif' files";
> -    maintainers = [ ];
> +    maintainers = [ lib.maintainers.sandwoodjones ];
>      platforms = platforms.linux;
>      license = licenses.bsd3;

```suggestion
    platforms = lib.platforms.linux;
    license = lib.licenses.bsd3;
```
