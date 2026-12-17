From: "rlue" <rlue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: dotnet-stage0-sdk (`aarch64-linux`)
Date: Thu, 17 Dec 2026 17:27:04 +0000
Message-ID: <603842.c7814597092@nixpkgs.nixlore.dev>
In-Reply-To: <603842@nixpkgs.nixlore.dev>
References: <603842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/603842#issuecomment-7814597092
X-GitHub-Login: rlue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261217172704.Mev4Zezhqc8f-TQzb4FiY3bZq-2wIGQXk2djqDU6WLs@z>

From Claude:

> - [Hydra log](https://cache.nixos.org/log/qczlb9zq6lj2jcyn8mi9fanqv6ccvp1r-dotnet-stage0-vmr-10.0.15.drv)
>   The SDK repo build starts and the log just ends there:
>
>   ```
>   // ...
>     DirSize Before Building sdk
>     Filesystem      Size  Used Avail Use% Mounted on
>     zroot/root      1.8T  1.2T  522G  71% /build
>   buildPhase completed in 3 hours 5 minutes 21 seconds
>   Running phase: installPhase
>   ```
> - Suggested hardening: in [pkgs/development/compilers/dotnet/source/vmr.nix](https://github.com/NixOS/nixpkgs/blob/904a2ec1a7a0557c117fb8d78ec69f7aa97d27bc/pkgs/development/compilers/dotnet/source/vmr.nix#L562-L606), installPhase should fail if no dotnet-sdk-*.tar.gz exists under artifacts/assets/Release. Then a silent SDK failure can't be cached as a success.
