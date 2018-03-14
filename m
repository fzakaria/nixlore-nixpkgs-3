From: "Avaq" <Avaq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installed nodePackage has a dependency issue
Date: Wed, 14 Mar 2018 12:58:06 +0000
Message-ID: <36981.c373011389@nixpkgs.nixlore.dev>
In-Reply-To: <36981@nixpkgs.nixlore.dev>
References: <36981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36981#issuecomment-373011389
X-GitHub-Login: Avaq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking into this. The `package.json` in the installed `append-tree` package lists a different version number for its `process-nextick-args` - instead of the `^1.0.7` seen in the repo, it is pinned to `2.0.0`.

When installed via npm, the package.json is normal.

```console
git diff /tmp/dat/node_modules/append-tree/package.json /nix/store/nzpc1pymvd3f1hcm8mcdcgpiipgyw6mm-node-dat-13.10.0/lib/node_modules/dat/node_modules/append-tree/package.json
```

```diff
diff --git a/tmp/dat/node_modules/append-tree/package.json b/nix/store/nzpc1pymvd3f1hcm8mcdcgpiipgyw6mm-node-dat-13.10.0/lib/node_modules/dat/node_modules/append-tree/package.json
index 5f5a0f5..1a3a83b 100644
--- a/tmp/dat/node_modules/append-tree/package.json
+++ b/nix/store/nzpc1pymvd3f1hcm8mcdcgpiipgyw6mm-node-dat-13.10.0/lib/node_modules/dat/node_modules/append-tree/package.json
[...omitted...]
   "dependencies": {
-    "array-lru": "^1.1.1",
-    "codecs": "^1.2.0",
-    "from2": "^2.3.0",
-    "inherits": "^2.0.3",
-    "mutexify": "^1.1.0",
-    "process-nextick-args": "^1.0.7",
-    "protocol-buffers-encodings": "^1.1.0",
-    "varint": "^5.0.0"
+    "array-lru": "1.1.1",
+    "codecs": "1.2.0",
+    "from2": "2.3.0",
+    "inherits": "2.0.3",
+    "mutexify": "1.2.0",
+    "process-nextick-args": "2.0.0",
+    "protocol-buffers-encodings": "1.1.0",
+    "varint": "3.0.1"
   },
[...omitted...]
```
