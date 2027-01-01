From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] box86: Migrate to by-name, modernize
Date: Fri, 01 Jan 2027 20:25:54 +0000
Message-ID: <610247.rc5118729774@nixpkgs.nixlore.dev>
In-Reply-To: <610247.patch.2725759d0700@nixpkgs.nixlore.dev>
References: <610247@nixpkgs.nixlore.dev> <610247.patch.2725759d0700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610247#discussion_r5118729774
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270101202554.iL7qU-2pgVhzObDZmxIMcDPlfU3F8hmBL2zhdDsb3zY@z>

> diff --git a/pkgs/applications/emulators/box86/default.nix b/pkgs/applications/emulators/box86/default.nix
> @@ -7,12 +7,11 @@
> [...]
> +  hello,
> +  pkgsCross,
> +  hello-x86_32 ? if stdenv.hostPlatform.isx86_32 then hello else pkgsCross.gnu32.hello,
>  }:
>  
> -# Currently only supported on specific archs
> -assert withDynarec -> stdenv.hostPlatform.isAarch32;
> -

Part of the wrong commit.
