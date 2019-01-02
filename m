From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] WIP: EDK2, OVMF.fd: fixes for cross-compilation + dependencies + armv7l
Date: Wed, 02 Jan 2019 04:10:54 +0000
Message-ID: <53064.rc244660793@nixpkgs.nixlore.dev>
In-Reply-To: <53064.rc244658318@nixpkgs.nixlore.dev>
References: <53064@nixpkgs.nixlore.dev> <53064.rc244658318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53064#discussion_r244660793
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/OVMF/default.nix b/pkgs/applications/virtualization/OVMF/default.nix
> @@ -1,19 +1,24 @@
> [...]
>      throw "Unsupported architecture";
>  
> +  crossCompiling = stdenv.buildPlatform != stdenv.hostPlatform;
> +
>    version = (builtins.parseDrvName edk2.name).version;
>  
> -  src = edk2.src;
> +  inherit (edk2) src targetArch;

Yeah, lack of experience, and "target" sounding more like what you want to target as a platform. Fixed. (And I do understand how the names are the conventional names used by tools like autocon.)
