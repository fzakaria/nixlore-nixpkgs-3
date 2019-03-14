From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Electron cash update
Date: Thu, 14 Mar 2019 10:24:17 +0000
Message-ID: <57594.rc265502314@nixpkgs.nixlore.dev>
In-Reply-To: <57594.patch.32c205789e55@nixpkgs.nixlore.dev>
References: <57594@nixpkgs.nixlore.dev> <57594.patch.32c205789e55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57594#discussion_r265502314
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/electron-cash/default.nix b/pkgs/applications/misc/electron-cash/default.nix
> @@ -40,26 +41,22 @@ python3Packages.buildPythonApplication rec {
> [...]
> -    mv $out/${python.sitePackages}/homeless-shelter/.local/share $out
> -    rm -rf $out/${python.sitePackages}/homeless-shelter
> -
>      substituteInPlace $out/share/applications/electron-cash.desktop \
>        --replace "Exec=electron-cash %u" "Exec=$out/bin/electron-cash %u"
> 
> +    substituteInPlace $out/share/applications/electron-cash.desktop \
> +      --replace "Exec=electron-cash --testnet %u" "Exec=$out/bin/electron-cash --testnet %u"

```suggestion
      --replace "Exec=electron-cash" "Exec=$out/bin/electron-cash"
```
