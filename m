From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lidarr: 3.1.6.5079 -> 4.0.0.5292
Date: Fri, 18 Dec 2026 13:21:46 +0000
Message-ID: <603185.rc4977931254@nixpkgs.nixlore.dev>
In-Reply-To: <603185.rc4950700323@nixpkgs.nixlore.dev>
References: <603185@nixpkgs.nixlore.dev> <603185.rc4950700323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603185#discussion_r4977931254
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/lidarr/package.nix b/pkgs/by-name/li/lidarr/package.nix
> @@ -22,18 +22,18 @@ let
> [...]
> -    hash = "sha256-vazxW5aYlUjXo2SNSyspc+hk1HoLHI0brbm7e/qSrk0=";
> +    hash = "sha256-4Zyw8Y2i9TlwDgTLcUYUqYsM360cvA4mE5KvA6mhY9s=";
>    };
>  
>    postPatch = ''
>      mv src/NuGet.config NuGet.Config
> -    rm -r src/Runtimes
> +    substituteInPlace global.json --replace-warn "10.0.405" "${dotnetCorePackages.sdk_10_0.version}"

That landed, removed the hack.
