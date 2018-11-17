From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: init at 11.5.0
Date: Sat, 17 Nov 2018 11:57:17 +0000
Message-ID: <48911.c439611324@nixpkgs.nixlore.dev>
In-Reply-To: <48911@nixpkgs.nixlore.dev>
References: <48911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48911#issuecomment-439611324
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran it again with:

```
diff --git a/pkgs/development/web/nodejs/nodejs.nix b/pkgs/development/web/nodejs/nodejs.nix
index ea764ef22e6..e34711226e1 100644
--- a/pkgs/development/web/nodejs/nodejs.nix
+++ b/pkgs/development/web/nodejs/nodejs.nix
@@ -107,6 +107,7 @@ in
     };

     meta = {
+      timeout = 0;
       description = "Event-driven I/O framework for the V8 JavaScript engine";
       homepage = https://nodejs.org;
       license = licenses.mit;
```

But got the same behaviour:

```
installing /nix/store/0nsb1clih5k3d07xsb8sr4c315sybcnj-nodejs-11.0.0/lib/node_modules/npm/doc/cli/npm-update.md
installing /nix/store/0nsb1clih5k3d07xsb8sr4c315sybcnj-nodejs-11.0.0/lib/node_modules/npm/doc/cli/npm-bin.md
installing /nix/store/0nsb1clih5k3d07xsb8sr4c315sybcnj-nodejs-11.0.0/lib/node_modules/npm/doc/cli/npm-stop.md
installing /nix/store/0nsb1clih5k3d07xsb8sr4c31
builder for '/nix/store/k1ww35ij6c9r0vxxrqpmid1lpmhpq3zm-nodejs-11.0.0.drv' failed with exit code 2
error: build of '/nix/store/k1ww35ij6c9r0vxxrqpmid1lpmhpq3zm-nodejs-11.0.0.drv' failed
```

I also tried setting it to 1, but that didn't timeout the build! I think the timeout option in meta is not a valid option.

Also note that I tried:

```
nix-build --timeout 1 -A nodejs-11_x .
```

But that outputs the following:

```
these derivations will be built:
  /nix/store/k1ww35ij6c9r0vxxrqpmid1lpmhpq3zm-nodejs-11.0.0.drv
building '/nix/store/k1ww35ij6c9r0vxxrqpmid1lpmhpq3zm-nodejs-11.0.0.drv'...
unpacking sources
unpacking source archive /nix/store/8z1ffbbh6l6a9rip5dl988h1rqdwanjp-node-v11.0.0.tar.xz
building of '/nix/store/k1ww35ij6c9r0vxxrqpmid1lpmhpq3zm-nodejs-11.0.0.drv' timed out after 1 seconds
error: build of '/nix/store/k1ww35ij6c9r0vxxrqpmid1lpmhpq3zm-nodejs-11.0.0.drv' failed
```

So, the timeout option of nix-build *does* output that the build did timeout after X seconds. That does not happen for the failing build, so I'm still unsure whether timeouts are related.
