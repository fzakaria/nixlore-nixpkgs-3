From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkmanager: allow iwd as Wi-Fi backend
Date: Thu, 05 Sep 2019 23:20:33 +0000
Message-ID: <68147.rc321523545@nixpkgs.nixlore.dev>
In-Reply-To: <68147.patch.86dea5559fca@nixpkgs.nixlore.dev>
References: <68147@nixpkgs.nixlore.dev> <68147.patch.86dea5559fca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68147#discussion_r321523545
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/networkmanager.nix b/nixos/modules/services/networking/networkmanager.nix
> @@ -232,6 +234,12 @@ in {
>        wifi = {
>          macAddress = macAddressOpt;
>  
> +        backend = mkOption {
> +          type = types.enum ["wpa_supplicant" "iwd"];
> +          default = "wpa_supplicant";
> +          description = "WiFi Backend to be used by NetworkManager";

```suggestion
          description = ''
            Specify the Wi-Fi backend used for the device. 
            Currently supported are <option>wpa_supplicant</option> and <option>iwd</option> (experimental). 
          ";
```
Upstream description
* https://developer.gnome.org/NetworkManager/stable/NetworkManager.conf.html
