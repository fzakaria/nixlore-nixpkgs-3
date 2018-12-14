From: "Twey" <Twey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libcxxabi: also install libc++abi.a
Date: Fri, 14 Dec 2018 11:11:43 +0000
Message-ID: <51960.rc241720515@nixpkgs.nixlore.dev>
In-Reply-To: <51960.rc241564842@nixpkgs.nixlore.dev>
References: <51960@nixpkgs.nixlore.dev> <51960.rc241564842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51960#discussion_r241720515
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

The argument expected by `makeStaticLibraries` has a double negative — it's called `dontDisableStatic`.  If we're going to add an argument to things, shouldn't we stick to that convention?

```
[twey@uruz:~/nix/nixpkgs]$ grep -Irc enableStatic | awk -F: '{ s += $2 } END { print s }'
49

[twey@uruz:~/nix/nixpkgs]$ grep -Irc dontDisableStatic | awk -F: '{ s += $2 } END { print s }'
52
```

There doesn't seem to be consensus :laughing:
