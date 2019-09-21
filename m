From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkmanager: allow iwd as Wi-Fi backend
Date: Sat, 21 Sep 2019 23:00:37 +0000
Message-ID: <68147.c533835958@nixpkgs.nixlore.dev>
In-Reply-To: <68147@nixpkgs.nixlore.dev>
References: <68147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68147#issuecomment-533835958
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure why
```
networking.networkmanager.enable = true;  
networking.wireless.enable = true;
```
works for you, @worldofpeace. :thinking:
The assertion clearly rules that out. Do you have `networking.networkmanager.unmanaged` set to a non-empty list somewhere?

With the new changes here, though, I'd add this diff to the PR:
```diff
--- i/nixos/modules/services/networking/networkmanager.nix
+++ w/nixos/modules/services/networking/networkmanager.nix
@@ -394,10 +394,12 @@ in {
   config = mkIf cfg.enable {

     assertions = [
-      { assertion = config.networking.wireless.enable == true -> cfg.unmanaged != [];
+      { assertion = config.networking.wireless.enable ->
+          (cfg.unmanaged != [] || cfg.wifi.backend == null);
         message = ''
           You can not use networking.networkmanager with networking.wireless.
-          Except if you mark some interfaces as <literal>unmanaged</literal> by NetworkManager.
+          Except if you mark some interfaces as `unmanaged` by NetworkManager
+          or set the wifi backend to `null`.
         '';
       }
       { assertion = !dynamicHostsEnabled || (dynamicHostsEnabled && cfg.dns == "dnsmasq");
```
