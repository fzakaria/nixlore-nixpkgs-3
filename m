From: "connor-grady" <connor-grady@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lidarr: 3.1.6.5079 -> 4.0.0.5292
Date: Wed, 16 Dec 2026 18:00:55 +0000
Message-ID: <603185.rc4950700323@nixpkgs.nixlore.dev>
In-Reply-To: <603185.patch.bac325672833@nixpkgs.nixlore.dev>
References: <603185@nixpkgs.nixlore.dev> <603185.patch.bac325672833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603185#discussion_r4950700323
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216180055.vIVEMKrY-SerJk1A9OflOLYiix7f4QptFEgl6IS_XtA@z>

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

```suggestion
    substituteInPlace global.json \
      --replace-fail '"10.0.405"' '"${finalAttrs.dotnet-sdk.version}"'
```
What is best practice here long term? Should we drop the patch once #600349 lands?
