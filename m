From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] franz: use wrapGAppsHook
Date: Thu, 27 Jun 2019 02:44:49 +0000
Message-ID: <63761.rc297956690@nixpkgs.nixlore.dev>
In-Reply-To: <63761.patch.5fff5efea23e@nixpkgs.nixlore.dev>
References: <63761@nixpkgs.nixlore.dev> <63761.patch.5fff5efea23e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63761#discussion_r297956690
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/franz/default.nix b/pkgs/applications/networking/instant-messengers/franz/default.nix
> @@ -37,8 +37,10 @@ in stdenv.mkDerivation rec {
>        --replace Exec=\"/opt/Franz/franz\" Exec=franz
>    '';
>  
> +  dontWrapGApps = true;
> +
>    postFixup = ''
> -    wrapProgram $out/opt/Franz/franz --prefix PATH : ${xdg_utils}/bin
> +    wrapProgram $out/opt/Franz/franz --prefix PATH : ${xdg_utils}/bin "''${gappsWrapperArgs[@]}"

```suggestion
    wrapProgram $out/opt/Franz/franz \
      --prefix PATH ":" ${xdg_utils}/bin \ 
      "''${gappsWrapperArgs[@]}"
```
