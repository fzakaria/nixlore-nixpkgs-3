From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/bamf: generate bamf-2.index
Date: Sat, 09 Feb 2019 05:52:50 +0000
Message-ID: <55470.rc255288924@nixpkgs.nixlore.dev>
In-Reply-To: <55470.patch.41c9910b75af@nixpkgs.nixlore.dev>
References: <55470@nixpkgs.nixlore.dev> <55470.patch.41c9910b75af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55470#discussion_r255288924
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/bamf.nix b/nixos/modules/services/desktops/bamf.nix
> @@ -19,5 +19,12 @@ with lib;
>      services.dbus.packages = [ pkgs.bamf ];
>  
>      systemd.packages = [ pkgs.bamf ];
> +
> +    environment.extraSetup = ''
> +      if [ -w $out/share/applications ]; then
> +          echo "Rebuilding bamf-2.index..."
> +          ${pkgs.bamf.passthru.update-index} $out/share/applications > $out/share/applications/bamf-2.index

`passthru` should not be used when referring to a key from there

```suggestion
          ${pkgs.bamf.update-index} $out/share/applications > $out/share/applications/bamf-2.index
```
