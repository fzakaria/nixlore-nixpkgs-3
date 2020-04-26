From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luajit_2_0, luajit_2_1: bump to 2020-03-20, GC64 mode switch
Date: Sun, 26 Apr 2020 06:35:36 +0000
Message-ID: <85483.rc415231755@nixpkgs.nixlore.dev>
In-Reply-To: <85483.patch.b67cbe5a2d5b@nixpkgs.nixlore.dev>
References: <85483@nixpkgs.nixlore.dev> <85483.patch.b67cbe5a2d5b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85483#discussion_r415231755
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/luajit/default.nix b/pkgs/development/interpreters/luajit/default.nix
> @@ -10,6 +11,7 @@
>  , enableFFI ? true
>  , enableJIT ? true
>  , enableJITDebugModule ? enableJIT
> +, enableGC64 ? false

```suggestion
, enableGC64 ? stdenv.hostPlatform.isAarch64
```
If I read [upstream docs](https://github.com/LuaJIT/LuaJIT/commit/bd00094c3b50#diff-f49570660ffcc1927a88797c0f9778cdL212) right, we would otherwise be "downgrading" the default on aarch64.  (we can most likely just disregard mips here)
