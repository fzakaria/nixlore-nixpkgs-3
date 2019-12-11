From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] hopper: fix libxml2 dynamic linking issue
Date: Wed, 11 Dec 2019 22:34:23 +0000
Message-ID: <75522.rc356871877@nixpkgs.nixlore.dev>
In-Reply-To: <75522.patch.970e6452ed5f@nixpkgs.nixlore.dev>
References: <75522@nixpkgs.nixlore.dev> <75522.patch.970e6452ed5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75522#discussion_r356871877
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/hopper/default.nix b/pkgs/development/tools/analysis/hopper/default.nix
> @@ -1,42 +1,57 @@
> [...]
>  
>    installPhase = ''
>      mkdir -p $out/bin
>      mkdir -p $out/lib
>      mkdir -p $out/share
> +
>      cp $sourceRoot/opt/hopper-${rev}/bin/Hopper $out/bin/hopper
>      cp -r $sourceRoot/opt/hopper-${rev}/lib $out

I do not like all these libraries being vendored, could you perhaps only copy those that are not available in nixpkgs and add the rest to `buildInputs`?

```
── lib
│  ├── libBlocksRuntime.so.0
│  ├── libdispatch.so -> libdispatch.so.1
│  ├── libdispatch.so.0.1.3.1
│  ├── libdispatch.so.1 -> libdispatch.so.0.1.3.1
│  ├── libform.so.5
│  ├── libgnustep-base.so -> libgnustep-base.so.1.24
│  ├── libgnustep-base.so.1.24 -> libgnustep-base.so.1.24.9
│  ├── libgnustep-base.so.1.24.9
│  ├── libHopperCore.so
│  ├── libkqueue.so.0
│  ├── libncurses.so.5
│  ├── libobjc.so -> libobjc.so.4.6
│  ├── libobjc.so.4.6
│  ├── libobjcxx.so -> libobjcxx.so.4.6
│  ├── libobjcxx.so.4.6
│  ├── libpthread_workqueue.so.0
│  └── libtinfo.so.5
```
