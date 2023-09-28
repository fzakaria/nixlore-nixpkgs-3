From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/knot: allow full configuration by nix values
Date: Thu, 28 Sep 2023 14:31:39 +0000
Message-ID: <81460.rc1340249044@nixpkgs.nixlore.dev>
In-Reply-To: <81460.rc1340207289@nixpkgs.nixlore.dev>
References: <81460@nixpkgs.nixlore.dev> <81460.rc1340207289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81460#discussion_r1340249044
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/knot.nix b/nixos/modules/services/networking/knot.nix
> @@ -5,10 +5,110 @@ with lib;
> [...]
> +    quoteString = s: ''"${if builtins.typeOf s == "path" then s else toString s}"'';
> +    # We don't want to walk the insides of derivation attributes.
> +    doRecurse = val: isAttrs val && !isDerivation val;
> +
> +  in result;
> +
> +  configFile = if cfg.settingsFile != null then
> +    assert cfg.settings == {} && cfg.keyFiles == [];

I ended up with this diff to have an identical knot.conf file without rewriting my config.

```diff
diff --git machines/neon/configuration.nix machines/neon/configuration.nix
index 947b152..594c898 100644
--- machines/neon/configuration.nix
+++ machines/neon/configuration.nix
@@ -134,10 +134,8 @@

     knot = {
       enable = true;
-      keyFiles = [
-        config.sops.secrets."knot/keyFile".path
-      ];
-      extraConfig = /* yaml */ ''
+      settingsFile = pkgs.writeText "knot.conf" /* yaml */ ''
+        include: ${config.sops.secrets."knot/keyFile".path}
         acl:
           - id: transfer
             key: transfer
```
