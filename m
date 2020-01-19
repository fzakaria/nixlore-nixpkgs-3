From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] dotnet-sdk: Allow multiple packages
Date: Sun, 19 Jan 2020 07:29:40 +0000
Message-ID: <73262.c575975567@nixpkgs.nixlore.dev>
In-Reply-To: <73262@nixpkgs.nixlore.dev>
References: <73262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73262#issuecomment-575975567
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would probably use a shell.nix in the repository that you need it:
```
with import <nixpkgs> {};

mkShell rec {
  name = "dotnet";
  buildInputs = [
    (with dotnetCorePackages; combinePackages [ sdk_3_1 sdk_2_1 ])
  ];
}
```
doing `nix-shell` will then read in the shell.nix and give you a dotnet with:
```
$ dotnet --info
.NET Core SDK (reflecting any global.json):
 Version:   3.1.100
 Commit:    cd82f021f4

Runtime Environment:
 OS Name:     nixos
 OS Version:  20.03pre209250.7184df6beb8
 OS Platform: Linux
 RID:         linux-x64
 Base Path:   /nix/store/cdns908qgng8rk0ngm1dqrd5q1qqnhqa-dotnet-sdk-3.1.100/sdk/3.1.100/

Host (useful for support):
  Version: 3.1.0
  Commit:  65f04fb6db

.NET Core SDKs installed:
  2.1.509 [/nix/store/sdsv8i00h54iii9j8wsrxkjplvmc8z3m-dotnet-core-combined/sdk]
  3.1.100 [/nix/store/sdsv8i00h54iii9j8wsrxkjplvmc8z3m-dotnet-core-combined/sdk]

.NET Core runtimes installed:
  Microsoft.AspNetCore.All 2.1.13 [/nix/store/sdsv8i00h54iii9j8wsrxkjplvmc8z3m-dotnet-core-combined/shared/Microsoft.AspNetCore.All]
  Microsoft.AspNetCore.App 2.1.13 [/nix/store/sdsv8i00h54iii9j8wsrxkjplvmc8z3m-dotnet-core-combined/shared/Microsoft.AspNetCore.App]
  Microsoft.AspNetCore.App 3.1.0 [/nix/store/sdsv8i00h54iii9j8wsrxkjplvmc8z3m-dotnet-core-combined/shared/Microsoft.AspNetCore.App]
  Microsoft.NETCore.App 2.1.13 [/nix/store/sdsv8i00h54iii9j8wsrxkjplvmc8z3m-dotnet-core-combined/shared/Microsoft.NETCore.App]
  Microsoft.NETCore.App 3.1.0 [/nix/store/sdsv8i00h54iii9j8wsrxkjplvmc8z3m-dotnet-core-combined/shared/Microsoft.NETCore.App]

To install additional .NET Core runtimes or SDKs:
  https://aka.ms/dotnet-download
```
