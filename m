From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qutebrowser: add wrapQtAppsHook
Date: Sun, 04 Aug 2019 10:08:23 +0000
Message-ID: <65895.rc310380041@nixpkgs.nixlore.dev>
In-Reply-To: <65895.patch.fa7716c6b527@nixpkgs.nixlore.dev>
References: <65895@nixpkgs.nixlore.dev> <65895.patch.fa7716c6b527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65895#discussion_r310380041
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/qutebrowser/default.nix b/pkgs/applications/networking/browsers/qutebrowser/default.nix
> @@ -95,6 +98,12 @@ in python3Packages.buildPythonApplication rec {
>      done
>    '';
>  
> +  postFixup = ''
> +    wrapProgram $out/bin/qutebrowser \
> +      "''${gappsWrapperArgs[@]}" \
> +      "''${qtWrapperArgs[@]}" \

```suggestion
      "''${qtWrapperArgs[@]}"
```
