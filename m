From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sources: Add explicitSource
Date: Wed, 07 Dec 2022 21:16:19 +0000
Message-ID: <56985.rc1042689629@nixpkgs.nixlore.dev>
In-Reply-To: <56985.patch.d3dcd7168343@nixpkgs.nixlore.dev>
References: <56985@nixpkgs.nixlore.dev> <56985.patch.d3dcd7168343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56985#discussion_r1042689629
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/sources.nix b/lib/sources.nix
> @@ -176,4 +176,214 @@ rec {
> [...]
> +  #     isPrefixOfLeafPath [a b c]   tree == true
> +  #     isPrefixOfLeafPath [a b c x] tree == true
> +  #     isPrefixOfLeafPath [a d]     tree == false
> +  isPrefixOfLeafPath = path: tree:
> +    if tree == null
> +      then true
> +      else
> +        if path == []

Avoid the hadoukif
![image](https://user-images.githubusercontent.com/5954806/206297597-85ba1d81-0f02-4d64-b34d-3f835ba34e8d.png)

Usually we pile the `else if`s 

```
if cond1 then val1
else if cond2 then val2
else if cond3 then val3
else ...
```
