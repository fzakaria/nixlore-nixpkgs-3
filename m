From: "P-E-Meunier" <P-E-Meunier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/48] Reintroducing mkRustCrate
Date: Tue, 05 Dec 2017 13:04:19 +0000
Message-ID: <31150.rc154937813@nixpkgs.nixlore.dev>
In-Reply-To: <31150.rc154919836@nixpkgs.nixlore.dev>
References: <31150@nixpkgs.nixlore.dev> <31150.rc154919836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31150#discussion_r154937813
X-GitHub-Login: P-E-Meunier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/carnix.nix b/pkgs/build-support/rust/carnix.nix
> @@ -444,167 +460,416 @@ let kernel = buildPlatform.parsed.kernel.name;
> [...]
>        ++ (if (kernel == "linux" || kernel == "darwin") then [ libc_0_2_33 ] else [])
> -      ++ (if kernel == "windows" then [ dbghelp_sys_0_2_0 kernel32_sys_0_2_2 winapi_0_2_8 ] else []);
> -    features = [ "backtrace-sys" "coresymbolication" "dbghelp" "dbghelp-sys" "dladdr" "kernel32-sys" "libbacktrace" "libunwind" "winapi" ];
> -  };
> -  backtrace_sys_0_1_16 = backtrace_sys_0_1_16_ {
> +      ++ (if kernel == "windows" then [ dbghelp_sys_0_2_0 kernel32_sys_0_2_2 winapi_0_2_8 ]
> +      ++ (if lib.lists.any (x: x == "dbghelp-sys") features then [dbghelp_sys_0_2_0] else [])      ++ (if lib.lists.any (x: x == "kernel32-sys") features then [kernel32_sys_0_2_2] else [])      ++ (if lib.lists.any (x: x == "winapi") features then [winapi_0_2_8] else []) else []);
> +    features = mkFeatures backtrace_0_3_4_features;

Previously, Carnix was resolving the dependencies itself. This is not only redundant with what Nix can do, it can also become wrong when some features of some dependencies are enabled only on some platforms (a problem detected by @grahamc).

I'm now using the following trick to resolve features: each package `A` that wants feature f from dependency `B` adds the following line to the "function calls" part of the file:

```
B."f".from_A = true;
```

Then, `mkFeatures` aggregates all such declarations and decides whether "f" should be enabled on package B. Sometimes, feature requests can get more complicated and include `if` statements about the platform, or the activation of another feature.

The "default" feature is trickier, since it is enabled if either no dependent package mentions it, or at least one doesn't want "use-default-features".
