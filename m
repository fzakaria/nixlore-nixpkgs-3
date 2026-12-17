From: "Tiebe" <Tiebe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitfocus-companion: more customisation over LD_LIBRARY_PATH
Date: Thu, 17 Dec 2026 13:58:22 +0000
Message-ID: <601630.rc4963271452@nixpkgs.nixlore.dev>
In-Reply-To: <601630.patch.4e618e4e8bb1@nixpkgs.nixlore.dev>
References: <601630@nixpkgs.nixlore.dev> <601630.patch.4e618e4e8bb1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601630#discussion_r4963271452
X-GitHub-Login: Tiebe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261217135822.qIiIPfPmvgpG1JdeHRGbnrMug2aMiM_i3li_EJDwV-c@z>

> diff --git a/pkgs/by-name/bi/bitfocus-companion/package.nix b/pkgs/by-name/bi/bitfocus-companion/package.nix
> @@ -144,12 +148,7 @@ stdenv.mkDerivation rec {
> [...]
>        --add-flags $out/share/bitfocus-companion/dist/main.js \
> -      --set LD_LIBRARY_PATH "${
> -        lib.makeLibraryPath [
> -          libusb1
> -          udev
> -        ]
> -      }" \
> +      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath moduleLibraries}" \

And then this would become:

```
lib.makeLibraryPath (
  [
    libusb1
    udev
  ]
  ++ extraModuleLibraries
)
```
