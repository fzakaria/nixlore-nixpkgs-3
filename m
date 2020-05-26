From: "baracoder" <baracoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains rider: backend on .Net Core support
Date: Tue, 26 May 2020 20:07:59 +0000
Message-ID: <86227.c634251458@nixpkgs.nixlore.dev>
In-Reply-To: <86227@nixpkgs.nixlore.dev>
References: <86227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86227#issuecomment-634251458
X-GitHub-Login: baracoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 on NixOS 20.03 it crashed once (i think it deactivated a plugin) then on the next start it worked

```
ls -l /nix/store/4xipi0l0rpzrdpxxhkiby1dn84h8nqx3-rider-2020.1.0/rider-2020.1.0/lib/ReSharperHost/linux-x64/dotnet
lrwxrwxrwx 1 root root 62  1. Jan 1970  /nix/store/4xipi0l0rpzrdpxxhkiby1dn84h8nqx3-rider-2020.1.0/rider-2020.1.0/lib/ReSharperHost/linux-x64/dotnet -> /nix/store/51zs832qmwqq8j9jimr99iglkmjmkwnc-dotnet-sdk-3.1.102/
```

```
.../linux-x64/dotnet/dotnet --info
.NET Core SDK (reflecting any global.json):
 Version:   3.1.102
 Commit:    573d158fea

Runtime Environment:
 OS Name:     nixos
 OS Version:  20.09pre226012.b47873026c7
 OS Platform: Linux
 RID:         linux-x64
 Base Path:   /nix/store/51zs832qmwqq8j9jimr99iglkmjmkwnc-dotnet-sdk-3.1.102/sdk/3.1.102/

Host (useful for support):
  Version: 3.1.2
  Commit:  916b5cba26

.NET Core SDKs installed:
  3.1.102 [/nix/store/51zs832qmwqq8j9jimr99iglkmjmkwnc-dotnet-sdk-3.1.102/sdk]

.NET Core runtimes installed:
  Microsoft.AspNetCore.App 3.1.2 [/nix/store/51zs832qmwqq8j9jimr99iglkmjmkwnc-dotnet-sdk-3.1.102/shared/Microsoft.AspNetCore.App]
  Microsoft.NETCore.App 3.1.2 [/nix/store/51zs832qmwqq8j9jimr99iglkmjmkwnc-dotnet-sdk-3.1.102/shared/Microsoft.NETCore.App]

To install additional .NET Core runtimes or SDKs:
  https://aka.ms/dotnet-download

```
