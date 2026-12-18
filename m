From: "yuyuyureka" <yuyuyureka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dotnet: Fix Zsh completions and generate native completions for SDK 10+
Date: Fri, 18 Dec 2026 15:29:46 +0000
Message-ID: <596042.c7844974912@nixpkgs.nixlore.dev>
In-Reply-To: <596042@nixpkgs.nixlore.dev>
References: <596042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596042#issuecomment-7844974912
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, I've identified this as breaking my pkgs.libation build on aarch64-linux:

```
cp: cannot stat '/nix/store/kmv3yvnf5z75myfwrib6jpk95wxfrpyh-dotnet-stage0-vmr-10.0.15/lib/dotnet-sdk-10.0.115-linux-arm64': No such file or directory                                      
error: builder for '/nix/store/25b8d9v4bhwdx44r0m1jj5qggykdhrw5-dotnet-stage0-sdk-10.0.115.drv' failed with exit code 1                                                                     
```

Would appreciate if you could take a look at why this may be failing ❤️
