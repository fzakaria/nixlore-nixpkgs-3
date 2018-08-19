From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvirt: darwin/linux fix dlopen("libjansson.so.4")
Date: Sun, 19 Aug 2018 12:17:42 +0000
Message-ID: <45324.c414123946@nixpkgs.nixlore.dev>
In-Reply-To: <45324@nixpkgs.nixlore.dev>
References: <45324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45324#issuecomment-414123946
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't understand what the problem is, the previous thread wasn't exactly productive.

But if you look at the build output (FYI. you don't need darwin for this) you'll see that there's a dylib instead of so, which is pretty common.

```
$ curl https://cache.nixos.org/fvzch4km3hqpz05752ndj99hqymk75qp.ls | brotli -d | jq .
...
          "libjansson.4.dylib"
          "libjansson.dylib"
          "libjansson.la"


$ nix-store -r /nix/store/fvzch4km3hqpz05752ndj99hqymk75qp-jansson-2.11 \
  && ls /nix/store/fvzch4km3hqpz05752ndj99hqymk75qp-jansson-2.11/lib
libjansson.4.dylib libjansson.dylib   libjansson.la      pkgconfig
```

So what's wrong with this?

```diff
     patchShebangs . # fixes /usr/bin/python references'
+    substituteInPlace src/util/virjsoncompat.c --replace \
+        '"libjansson.so.4"' '"${jansson}/lib/libjansson${targetPlatform.extensions.sharedLibrary}"'
   '';
```
