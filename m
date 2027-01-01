From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] box86: Migrate to by-name, modernize
Date: Fri, 01 Jan 2027 20:34:42 +0000
Message-ID: <610247.rc5118765300@nixpkgs.nixlore.dev>
In-Reply-To: <610247.rc5118729774@nixpkgs.nixlore.dev>
References: <610247@nixpkgs.nixlore.dev> <610247.rc5118729774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610247#discussion_r5118765300
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270101203442.vNDGjHNnP8kvJhInKapsofJ3FpTcDAvKZawxxsnBPV4@z>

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

Maybe you want it into the `box86: modernizing` commit? It's now in the right commit, I would say.
