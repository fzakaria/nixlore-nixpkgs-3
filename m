From: "apeyroux" <apeyroux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] protonmail-bridge: 1.2.3-1 -> 1.2.6-1
Date: Tue, 07 Apr 2020 17:48:44 +0000
Message-ID: <84430.c610529822@nixpkgs.nixlore.dev>
In-Reply-To: <84430@nixpkgs.nixlore.dev>
References: <84430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84430#issuecomment-610529822
X-GitHub-Login: apeyroux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested the build with this pr:https://github.com/NixOS/nixpkgs/pull/84232 and 

```diff
modified   pkgs/top-level/all-packages.nix
@@ -21348,7 +21348,7 @@ in
 
   properties-cpp = callPackage ../development/libraries/properties-cpp { };
 
-  protonmail-bridge = libsForQt512.callPackage ../applications/networking/protonmail-bridge { };
+  protonmail-bridge = libsForQt514.callPackage ../applications/networking/protonmail-bridge { };
 
   protonvpn-cli = callPackage ../applications/networking/protonvpn-cli { };
 ```

1.2.6-1 build without errors and cli works but by using X there is this message: 

> ./result/bin/protonmail-bridge: symbol lookup error: ./result/bin/protonmail-bridge: undefined symbol: _ZdlPvm, version Qt_5

Maybe a QT specialist has an idea? :)
