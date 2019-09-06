From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cupsd: passwordless admin for wheel with polkit
Date: Fri, 06 Sep 2019 23:06:08 +0000
Message-ID: <68218.rc321936817@nixpkgs.nixlore.dev>
In-Reply-To: <68218.patch.b9d9045d5745@nixpkgs.nixlore.dev>
References: <68218@nixpkgs.nixlore.dev> <68218.patch.b9d9045d5745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68218#discussion_r321936817
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/printing/cupsd.nix b/nixos/modules/services/printing/cupsd.nix
> @@ -291,6 +291,16 @@ in
>  
>      services.dbus.packages = [ cups.out ] ++ optional polkitEnabled cups-pk-helper;
>  
> +    # Allow asswordless printer admin for members of wheel group
> +    security.polkit.extraConfig = mkIf polkitEnabled ''
> +      polkit.addRule(function(action, subject) {
> +          if (action.id == "org.opensuse.cupspkhelper.mechanism.all-edit" &&
> +              subject.isInGroup("wheel")){

Ubuntu's rule uses a special `lpadmin` group which actually would help the fact that `wheel` could actually not be an admin identity.
```
Identity=unix-group:lpadmin;unix-group:admin;unix-group:sudo
```
