From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/roundcube: security improvements
Date: Tue, 14 Jan 2020 00:56:05 +0000
Message-ID: <77532.rc366106414@nixpkgs.nixlore.dev>
In-Reply-To: <77532.patch.b5d692e12336@nixpkgs.nixlore.dev>
References: <77532@nixpkgs.nixlore.dev> <77532.patch.b5d692e12336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77532#discussion_r366106414
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/roundcube.nix b/nixos/modules/services/mail/roundcube.nix
> @@ -83,14 +92,22 @@ in
>    };
>  
>    config = mkIf cfg.enable {
> +    # backward compatibility: if password is set but not passwordFile, make one.
> +    services.roundcube.database.passwordFile = mkIf (!localDB && cfg.database.password != "") (mkDefault pkgs.writeText "roundcube-password" cfg.database.password);

This breaks evaluation with the following error:

```
error: attempt to call something which is not a function but a set, at /nix/store/4l3zcwjxicb4dl8ah0b191ngjj12cia3-php8sjj62vdjfnnm26rlbmi9w3ydhw3x-source/nixos/modules/services/mail/roundcube.nix:96:96
```

Fixed this locally like this:

``` diff
diff --git a/nixos/modules/services/mail/roundcube.nix b/nixos/modules/services/mail/roundcube.nix
index c3ee29908a0..05d0aca0c13 100644
--- a/nixos/modules/services/mail/roundcube.nix
+++ b/nixos/modules/services/mail/roundcube.nix
@@ -93,7 +93,7 @@ in
 
   config = mkIf cfg.enable {
     # backward compatibility: if password is set but not passwordFile, make one.
-    services.roundcube.database.passwordFile = mkIf (!localDB && cfg.database.password != "") (mkDefault pkgs.writeText "roundcube-password" cfg.database.password);
+    services.roundcube.database.passwordFile = mkIf (!localDB && cfg.database.password != "") (mkDefault ("${pkgs.writeText "roundcube-password" cfg.database.password}"));
     warnings = lib.optional (!localDB && cfg.database.password != "") "services.roundcube.database.password is deprecated and insecure; use services.roundcube.database.passwordFile instead";
 
     environment.etc."roundcube/config.inc.php".text = ''
```
