From: "Jerryx0709" <Jerryx0709@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fred-tv: init at 1.9.2
Date: Tue, 29 Dec 2026 17:11:54 +0000
Message-ID: <604361.rc5088757263@nixpkgs.nixlore.dev>
In-Reply-To: <604361.patch.ad38baea2460@nixpkgs.nixlore.dev>
References: <604361@nixpkgs.nixlore.dev> <604361.patch.ad38baea2460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604361#discussion_r5088757263
X-GitHub-Login: Jerryx0709
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229171154.ArylBGHRc32chyYv0wNrxojraiz9Y3UPrtFwPhFJO4c@z>

> diff --git a/pkgs/by-name/fr/fred-tv/package.nix b/pkgs/by-name/fr/fred-tv/package.nix
> @@ -0,0 +1,108 @@
> [...]
> +    })
> +  '';
> +
> +  meta = {
> +    description = "IPTV client with M3U and Xtream Codes support";
> +    homepage = "https://github.com/Fredolx/open-tv";
> +    changelog = "https://github.com/Fredolx/open-tv/releases/tag/v${finalAttrs.version}";
> +    license = lib.licenses.gpl2Only;

```suggestion
    license = with lib.licenses; AND [
      gpl2Only
      asl20
    ];
```
The software bundles roboto fonts which are licensed under Apache 2.0.
