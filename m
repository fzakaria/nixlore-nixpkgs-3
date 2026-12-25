From: "imnotpoz" <imnotpoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dotnet-sdk: add withWorkloads support
Date: Fri, 25 Dec 2026 15:22:11 +0000
Message-ID: <498033.c8069776976@nixpkgs.nixlore.dev>
In-Reply-To: <498033@nixpkgs.nixlore.dev>
References: <498033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498033#issuecomment-8069776976
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

alright, now that dotnet built I'm able to test this again and I hit this

```
No verified workload data for SDK 10.0.16; run pkgs/development/compilers/dotnet/update-workloads.sh 10.0
```

except I finally understand what's going on :P

`featureBands` is

```nix
  featureBands = {
    "10.0.115" = "10.0.100";
    "10.0.404" = "10.0.400";
  };
```

while tracing `sdk.version` gives me `10.0.16`

this is while using
```nix
    dotnet-sdk = dotnetCorePackages.sdk_10_0-source.withWorkloads [ "wasm-tools" ];
    dotnet-runtime = dotnetCorePackages.aspnetcore_10_0.withWorkloads [ "wasm-tools" ];
```
 in the package I'm working on

I'm not sure how to move forward with this
