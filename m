From: "P-E-Meunier" <P-E-Meunier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Carnix: 0.6.1 -> 0.6.4
Date: Sat, 03 Feb 2018 11:22:24 +0000
Message-ID: <34363.rc165812171@nixpkgs.nixlore.dev>
In-Reply-To: <34363.rc165811499@nixpkgs.nixlore.dev>
References: <34363@nixpkgs.nixlore.dev> <34363.rc165811499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34363#discussion_r165812171
X-GitHub-Login: P-E-Meunier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/carnix.nix b/pkgs/build-support/rust/carnix.nix
> @@ -461,690 +456,1053 @@ rec {
> [...]
> +      ++ (if features.backtrace_0_3_4."kernel32-sys" or false then [(kernel32_sys_0_2_2 { features = features; })] else [])
> +      ++ (if features.backtrace_0_3_4."winapi" or false then [(winapi_0_2_8 { features = features; })] else []) else []);
> +    features = mkFeatures (features.backtrace_0_3_4 or {});
> +  };
> +  backtrace_0_3_4_features = f:
> +    builtins.deepSeq f (lib.lists.foldl' (features: fun: fun features)
> +      (lib.attrsets.recursiveUpdate f (rec {
> +        backtrace_0_3_4."addr2line" =

It would be great, but it doesn't look like it's equivalent:
```
nix-repl> { a = false; }.a or { a = true; }.a
false
```
