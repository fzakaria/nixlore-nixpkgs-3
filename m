From: "chkno" <chkno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: neovim fails to build on master (due to lua / luarocks)
Date: Wed, 19 Feb 2020 01:05:21 +0000
Message-ID: <79870.c587982629@nixpkgs.nixlore.dev>
In-Reply-To: <79870@nixpkgs.nixlore.dev>
References: <79870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79870#issuecomment-587982629
X-GitHub-Login: chkno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The difference between `luajit.pkgs.luv` and `luajit.pkgs.luv.libluv`:
```
sdi() { nix show-derivation "$(nix-instantiate -A "$1")" | sed -r 's,/nix/store/[^/]{32},/nix/store/...,g'; }
diff -U999 <(sdi luajit.pkgs.luv) <(sdi luajit.pkgs.luv.libluv)
```
Cleaned up a little bit to make it easier to read:
```
 {
     "inputDrvs": {
       ...
+      "/nix/store/...-hook.drv": [
+        "out"
+      ],
     },
     ...
     "env": {
+      "NIX_LDFLAGS": "",
       ...
-      "nativeBuildInputs": "",
+      "nativeBuildInputs": "/nix/store/...-hook",
       ...
-      "preBuild": "sed -i 's,\\(option(WITH_SHARED_LIBUV.*\\)OFF,\\1ON,' CMakeLists.txt\nrm -rf deps/libuv\n",
+      "preBuild": "sed -i 's,\\(option(WITH_SHARED_LIBUV.*\\)OFF,\\1ON,' CMakeLists.txt\nrm -rf deps/libuv\n
+                   sed -i 's,\\(option(BUILD_MODULE.*\\)ON,\\1OFF,' CMakeLists.txt\n
+                   sed -i 's,\\(option(BUILD_SHARED_LIBS.*\\)OFF,\\1ON,' CMakeLists.txt\n
+                   sed -i 's,${INSTALL_INC_DIR},/1rz4g4znpzjwh1xymhjpm42vipw92pr73vdgl6xs1hycac8kf2n9/include/luv,' CMakeLists.txt\n",
       ...
     }
   }
 }
```
(I'm unable to build neovim on x86_64-linux on master.)
