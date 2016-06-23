From: "michalrus" <michalrus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add a module for Emacs daemon
Date: Thu, 23 Jun 2016 15:15:56 +0000
Message-ID: <16356.c228083275@nixpkgs.nixlore.dev>
In-Reply-To: <16356@nixpkgs.nixlore.dev>
References: <16356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16356#issuecomment-228083275
X-GitHub-Login: michalrus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@DamienCassou, sure. Something like that:

```
diff --git a/nixos/modules/services/editors/emacs.nix b/nixos/modules/services/editors/emacs.nix
index 92b9a90..777dd97 100644
--- a/nixos/modules/services/editors/emacs.nix
+++ b/nixos/modules/services/editors/emacs.nix
@@ -51,6 +51,18 @@ in {
         using the EDITOR environment variable.
       '';
     };
+
+    exportProfile = mkOption {
+      type = types.bool;
+      default = false;
+      example = true;
+      description = ''
+        When enabled, just before starting the daemon, will read
+        user’s custom environment variables defined in HOME (e.g.
+        in ~/.profile or similar) using user’s login shell of
+        choice for the task.
+      '';
+    };
   };

   config = mkIf cfg.enable {
@@ -59,7 +71,9 @@ in {

       serviceConfig = {
         Type      = "forking";
-        ExecStart = "${pkgs.bash}/bin/bash -c 'source ${config.system.build.setEnvironment}; exec ${cfg.package}/bin/emacs --daemon'";
+        ExecStart = ''
+          ${pkgs.bash}/bin/bash -c 'source ${config.system.build.setEnvironment}; exec $SHELL ${optionalString cfg.exportProfile "--login"} -c "exec ${cfg.package}/bin/emacs --daemon"'
+          '';
         ExecStop  = "${cfg.package}/bin/emacsclient --eval (kill-emacs)";
         Restart   = "always";
       };
```

On the other hand this is not just specific to Emacs… And this solution is a hack for Emacs only. I dunno. Reading some (global?) user defined variables might be considered… impure? =) Anyway, it’s for you to decide, thanks! /cc @kmicu
