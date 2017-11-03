From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rambox: build from source
Date: Fri, 03 Nov 2017 20:04:03 +0000
Message-ID: <31137.c341811984@nixpkgs.nixlore.dev>
In-Reply-To: <31137@nixpkgs.nixlore.dev>
References: <31137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31137#issuecomment-341811984
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 Thanks a lot! My build dir is different from yours for some reason:

```
diff -urNZ /nix/store/shm37242gb6m7nvnjg27a1x83ib6vrcz-node_modules/asap/package.json nix/store/mfb04xbqdmbh5cpmwqrhvq8jbmfb81lx-node_modules/asap/package.json
--- /nix/store/shm37242gb6m7nvnjg27a1x83ib6vrcz-node_modules/asap/package.json	1970-01-01 00:00:01.000000000 +0000
+++ nix/store/mfb04xbqdmbh5cpmwqrhvq8jbmfb81lx-node_modules/asap/package.json	1970-01-01 00:00:01.000000000 +0000
@@ -2,7 +2,7 @@
   "_args": [
     [
       "asap@2.0.6",
-      "/tmp/nix-build-node_modules.drv-0"
+      "/build"
     ]
   ],
   "_from": "asap@2.0.6",
@@ -26,7 +26,7 @@
   ],
   "_resolved": "https://registry.npmjs.org/asap/-/asap-2.0.6.tgz",
   "_spec": "2.0.6",
-  "_where": "/tmp/nix-build-node_modules.drv-0",
+  "_where": "/build",
   "browser": {
     "./asap": "./browser-asap.js",
     "./asap.js": "./browser-asap.js",
```

Of course this metadata should not affect the checksum. I've updated the fetcher to strip it using `jq`.
Also see https://github.com/npm/npm/issues/10393.
