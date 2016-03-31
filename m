From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_attribute_=E2=80=98dfVersion=E2=80=99_missing_while_evaluat?= =?utf-8?q?ing_dwarf=5Ffortress?=
Date: Thu, 31 Mar 2016 14:29:35 +0000
Message-ID: <13985.c203965175@nixpkgs.nixlore.dev>
In-Reply-To: <13985@nixpkgs.nixlore.dev>
References: <13985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13985#issuecomment-203965175
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's do more debugging if you have some time.

Please apply this patch:

```
--- a/pkgs/games/dwarf-fortress/wrapper/default.nix
+++ b/pkgs/games/dwarf-fortress/wrapper/default.nix
@@ -36,7 +36,7 @@ let
   };
 in

-assert lib.all (x: x.dfVersion == dwarf-fortress-original.dfVersion) pkgs;
+#assert lib.all (x: x.dfVersion == dwarf-fortress-original.dfVersion) pkgs;

 stdenv.mkDerivation rec {
   name = "dwarf-fortress-${dwarf-fortress-original.dfVersion}";
@@ -65,4 +65,6 @@ stdenv.mkDerivation rec {
   '';

   preferLocalBuild = true;
+
+  passthru.pkgs = pkgs;
 }
```

And then let's try to evaluate `map (x: x.name) dwarf-fortress-packages.dwarf-fortress.pkgs`

EDIT: While we are at it, also try `map (x: x.dfVersion) ....`
