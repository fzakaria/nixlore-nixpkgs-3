From: "GRBurst" <GRBurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flutter: init 1.12.13+hotfix.8
Date: Fri, 27 Mar 2020 22:01:19 +0000
Message-ID: <76420.c605333405@nixpkgs.nixlore.dev>
In-Reply-To: <76420@nixpkgs.nixlore.dev>
References: <76420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76420#issuecomment-605333405
X-GitHub-Login: GRBurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I will try to remerge it. I will see if I have still the same issues.

Tell me if I can assist you. I my branch I squashed first and then rebased (it is usually much easier in that order). See here: [flutter-testing](https://github.com/GRBurst/nixpkgs/commits/flutter-testing).
`all-packages.nix` contains a single diff then:
```diff
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f75fb2cf181..14fe343e261 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -26574,4 +26574,8 @@ in

   btcdeb = callPackage ../applications/blockchains/btcdeb {};

+  flutterPackages =
+    recurseIntoAttrs (callPackage ../development/compilers/flutter { });
+  flutter = flutterPackages.stable;
+
```
