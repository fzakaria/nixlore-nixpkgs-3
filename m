From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/48] Reintroducing mkRustCrate
Date: Sun, 10 Dec 2017 14:47:08 +0000
Message-ID: <31150.rc155949878@nixpkgs.nixlore.dev>
In-Reply-To: <31150.rc154919836@nixpkgs.nixlore.dev>
References: <31150@nixpkgs.nixlore.dev> <31150.rc154919836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31150#discussion_r155949878
X-GitHub-Login: Mic92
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

Is this equivalent to the following code?

```nix
{
crate_a = buildRustCrate {
   features = ["foo"]; # if "foo" would be a default feature
}; 
crate_b = { 
  dependencies = [ 
  (crate_a.override { features = ["foo" "bar"];} ) # if crate_b has requested "bar" in addition 
  ];
};
}
```
