From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dwarf-fortress-full, nixos.qt5.full, and qtquickcontrols conflict
Date: Sat, 15 Dec 2018 01:12:52 +0000
Message-ID: <51989.c447523582@nixpkgs.nixlore.dev>
In-Reply-To: <51989@nixpkgs.nixlore.dev>
References: <51989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51989#issuecomment-447523582
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you try this patch:

```
diff --git a/pkgs/development/libraries/qt-5/qt-env.nix b/pkgs/development/libraries/qt-5/qt-env.nix
index 49585f601d1..60fa977fe2d 100644
--- a/pkgs/development/libraries/qt-5/qt-env.nix
+++ b/pkgs/development/libraries/qt-5/qt-env.nix
@@ -18,4 +18,6 @@ buildEnv {
     Documentation = ${qtbase.qtDocPrefix}
     EOF
   '';
+
+  meta.priority = 10;
 }
```

?
