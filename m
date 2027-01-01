From: "jvanbruegge" <jvanbruegge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] authentik: 2026.5.6 -> 2026.8.7
Date: Fri, 01 Jan 2027 13:49:45 +0000
Message-ID: <580618.c8282433887@nixpkgs.nixlore.dev>
In-Reply-To: <580618@nixpkgs.nixlore.dev>
References: <580618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580618#issuecomment-8282433887
X-GitHub-Login: jvanbruegge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, one last change is needed, otherwise the UI won't load:
```diff
diff --git i/pkgs/by-name/au/authentik/package.nix w/pkgs/by-name/au/authentik/package.nix
index 2d4279067d32..d994bf8a32df 100644
--- i/pkgs/by-name/au/authentik/package.nix
+++ w/pkgs/by-name/au/authentik/package.nix
@@ -476,6 +476,8 @@ let
     postPatch = disableFips + ''
       substituteInPlace src/server/mod.rs \
         --replace-fail './lifecycle' "${authentik-django}/lifecycle"
+      substituteInPlace src/server/static.rs \
+        --replace-fail '"./web' "\"${authentik-django}/web"
     '';

     preBuild = ''
```
