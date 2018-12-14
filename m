From: "Twey" <Twey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libcxxabi: also install libc++abi.a
Date: Fri, 14 Dec 2018 11:12:44 +0000
Message-ID: <51960.rc241720807@nixpkgs.nixlore.dev>
In-Reply-To: <51960.rc241564842@nixpkgs.nixlore.dev>
References: <51960@nixpkgs.nixlore.dev> <51960.rc241564842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51960#discussion_r241720807
X-GitHub-Login: Twey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/5/libc++abi.nix b/pkgs/development/compilers/llvm/5/libc++abi.nix
> @@ -33,6 +33,7 @@ stdenv.mkDerivation {
>      ''
>      else ''
>        install -d -m 755 $out/include $out/lib
> +      install -m 644 lib/libc++abi.a $out/lib

But there are many more *files* with the double negative.

```
[twey@uruz:~/nix/nixpkgs]$ grep -Irl dontDisableStatic | wc -l
49

[twey@uruz:~/nix/nixpkgs]$ grep -Irl enableStatic | wc -l
19
```
