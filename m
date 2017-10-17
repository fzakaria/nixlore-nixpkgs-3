From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modemmanager: rename ModemManager.service to modem-manager.service
Date: Tue, 17 Oct 2017 21:54:00 +0000
Message-ID: <30452.rc145267300@nixpkgs.nixlore.dev>
In-Reply-To: <30452.rc145242170@nixpkgs.nixlore.dev>
References: <30452@nixpkgs.nixlore.dev> <30452.rc145242170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30452#discussion_r145267300
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/modem-manager/default.nix b/pkgs/tools/networking/modem-manager/default.nix
> @@ -30,7 +31,8 @@ stdenv.mkDerivation rec {
>    '';
>  
>    postInstall = ''
> -    mv $out/$out/etc/systemd/system/ModemManager.service $out/etc/systemd/system
> +    # rename to modem-manager to be in style
> +    mv $out/$out/etc/systemd/system/ModemManager.service $out/etc/systemd/system/modem-manager.service

Granted. I just found it weird renaming was done for `NetworkManager`, but not here. Should this also be reverted for `NetworkManager` then?
