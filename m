From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mesa: some drivers have problems with llvm-3.7
Date: Sat, 23 Jan 2016 17:58:51 +0000
Message-ID: <11467.c174208692@nixpkgs.nixlore.dev>
In-Reply-To: <11467@nixpkgs.nixlore.dev>
References: <11467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11467#issuecomment-174208692
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Following patch fixes the issue for me:

```
-  mesa_noglu = mesaDarwinOr (callPackage ../development/libraries/mesa {
-    # makes it slower, but during runtime we link against just mesa_drivers
-    # through /run/opengl-driver*, which is overriden according to config.grsecurity
-    grsecEnabled = true;
-  });
-  mesa_glu =  mesaDarwinOr (callPackage ../development/libraries/mesa-glu { });
-  mesa_drivers = mesaDarwinOr (
-    let mo = mesa_noglu.override {
-      grsecEnabled = config.grsecurity or false;
-      llvmPackages = llvmPackages_36; # various problems with 3.7; see #11367, #11467
-    };
-    in mo.drivers
-  );
+  mesa_noglu = mesaDarwinOr (callPackage ../development/libraries/mesa {  grsecEnabled = false;});
+  mesa_glu =  mesaDarwinOr (callPackage ../development/libraries/mesa-glu { grsecEnabled = false;});
+  mesa_drivers = mesaDarwinOr (mesa_noglu.drivers);
```
