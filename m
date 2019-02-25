From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mattermost-desktop: 4.1.2 -> 4.2.0
Date: Mon, 25 Feb 2019 21:06:46 +0000
Message-ID: <56289.rc260018006@nixpkgs.nixlore.dev>
In-Reply-To: <56289.patch.2e9c7418fe30@nixpkgs.nixlore.dev>
References: <56289@nixpkgs.nixlore.dev> <56289.patch.2e9c7418fe30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56289#discussion_r260018006
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/mattermost-desktop/default.nix b/pkgs/applications/networking/instant-messengers/mattermost-desktop/default.nix
> @@ -38,44 +38,52 @@ let
> [...]
>  
> -      patchShebangs $out/create_desktop_file.sh
> -      $out/create_desktop_file.sh
> +      patchShebangs $out/share/mattermost-desktop/create_desktop_file.sh
> +      $out/share/mattermost-desktop/create_desktop_file.sh
> +      rm $out/share/mattermost-desktop/create_desktop_file.sh
> +      mkdir -p $out/share/applications
> +      mv ./Mattermost.desktop \

```suggestion
      mv Mattermost.desktop \
```
