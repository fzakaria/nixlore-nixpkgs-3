From: "evenbrenden" <evenbrenden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] dotnet-sdk: Allow multiple packages
Date: Fri, 13 Dec 2019 14:51:49 +0000
Message-ID: <73262.c565469068@nixpkgs.nixlore.dev>
In-Reply-To: <73262@nixpkgs.nixlore.dev>
References: <73262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73262#issuecomment-565469068
X-GitHub-Login: evenbrenden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am not sure about this change. This could break some of the packages, which depend on the current version of dotnet-sdk:
> 
> ```
> % grep -irnl dotnet-sdk
> ..
> pkgs/applications/blockchains/wasabiwallet/default.nix
> pkgs/development/python-modules/dotnetcore2/default.nix
> pkgs/development/tools/build-managers/msbuild/default.nix
> pkgs/servers/nosql/eventstore/default.nix
> pkgs/servers/jellyfin/default.nix
> pkgs/top-level/python-packages.nix
> ```

Ah, right. Never mind then - I suppose updating (which includes checking each of these and possibly fixing them to 2.2) warrants a separate issue in any case.
