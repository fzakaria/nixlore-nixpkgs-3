From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gocryptfs: 1.6.1 -> 1.7
Date: Thu, 11 Jul 2019 13:43:17 +0000
Message-ID: <64614.rc302549655@nixpkgs.nixlore.dev>
In-Reply-To: <64614.patch.dccd1e9d052b@nixpkgs.nixlore.dev>
References: <64614@nixpkgs.nixlore.dev> <64614.patch.dccd1e9d052b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64614#discussion_r302549655
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/gocryptfs/default.nix b/pkgs/tools/filesystems/gocryptfs/default.nix
> @@ -18,10 +20,18 @@ buildGoPackage rec {
> [...]
> +    sha256 = "1sr3i73haw07faqpw785cdda2kna8q3a0zhwab1p3i935rvp4qaa";
>    };
>  
> +  patches = [
> +    (fetchpatch {
> +      name = "fix-unix2syscall_darwin.go-build-failure.patch";
> +      url = "https://github.com/rfjakob/gocryptfs/commit/b1468a732fa26550f2a6f8a21cc7bd47b65a8c96.patch";
> +      sha256 = "1c9yjnidz47v0kslrip2938cvkwshqin2739561imjcs0d7rijik";

```suggestion
      sha256 = "19nw21h07s7w7bncwk6c3mlgz4fpms45g5q4s107h1j95igxz4lh";
```

Hash I get locally. `fetchpatch` normalizes patches so, for example, the hash you'd get from `nix-prefetch-url` won't be correct because the end result is different. I usually TOFU it using a placeholder hash.
