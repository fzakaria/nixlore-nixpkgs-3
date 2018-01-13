From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: idris: Error building package - "addEnvHooks: command not found"
Date: Sat, 13 Jan 2018 21:22:56 +0000
Message-ID: <33820.c357468257@nixpkgs.nixlore.dev>
In-Reply-To: <33820@nixpkgs.nixlore.dev>
References: <33820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33820#issuecomment-357468257
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following patch (cargo-culted from a sibling file at https://github.com/NixOS/nixpkgs/blob/1a54596d50615e60f14a0e7bb7012dff87609fa2/pkgs/development/idris-modules/with-packages.nix#L17) seems to fix the build for me:

```
diff --git a/pkgs/development/idris-modules/build-idris-package.nix b/pkgs/development/idris-modules/build-idris-package.nix
index 66eddd0e360..3313b74714f 100644
--- a/pkgs/development/idris-modules/build-idris-package.nix
+++ b/pkgs/development/idris-modules/build-idris-package.nix
@@ -19,7 +19,7 @@
     }
 
     # All run-time deps
-    addEnvHooks 0 addIdrisLibs
+    envHostTargetHooks+=(addIdrisLibs)
   '';
 
   buildPhase = ''
```

but I don't know if that's the correct incantation. Perhaps @Ericson2314 could help us here as it seems related to the recent cross changes?
