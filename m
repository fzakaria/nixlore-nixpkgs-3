From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add generic x86_32 support
Date: Fri, 21 Dec 2018 18:22:21 +0000
Message-ID: <52634.rc243656594@nixpkgs.nixlore.dev>
In-Reply-To: <52634.patch.33f4c983ed88@nixpkgs.nixlore.dev>
References: <52634@nixpkgs.nixlore.dev> <52634.patch.33f4c983ed88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52634#discussion_r243656594
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/inspect.nix b/lib/systems/inspect.nix
> @@ -8,8 +8,12 @@ let abis = lib.mapAttrs (_: abi: builtins.removeAttrs abi [ "assertions" ]) abis
>  
>  rec {
>    patterns = rec {
> +    isi386         = { cpu = cpuTypes.i386; };

Do you expect needing these? My thinking would be we would just use x86_32 as much as possible. We are doing a similar thing with isAarch32 as well. Even without these you can always do:

```
stdenv.hostPlatform.parsed.cpu.name == "i386"
```

if you really need a condition on a certain micro architecture.
