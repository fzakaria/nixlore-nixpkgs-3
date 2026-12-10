From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lk-jwt-service: migrate to rfc42-style options
Date: Thu, 10 Dec 2026 11:30:30 +0000
Message-ID: <597271.rc4871582202@nixpkgs.nixlore.dev>
In-Reply-To: <597271.patch.81d706a7b253@nixpkgs.nixlore.dev>
References: <597271@nixpkgs.nixlore.dev> <597271.patch.81d706a7b253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597271#discussion_r4871582202
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210113030.yWF4HEi_AyiRru8yAhNXgownMalHPy5WTQxga-XDOmM@z>

> diff --git a/nixos/modules/services/matrix/lk-jwt-service.nix b/nixos/modules/services/matrix/lk-jwt-service.nix
> @@ -6,38 +6,78 @@
> [...]
> +
>      package = lib.mkPackageOption pkgs "lk-jwt-service" { };
>  
> -    livekitUrl = lib.mkOption {
> -      type = lib.types.strMatching "^wss?://.*";
> -      example = "wss://example.com/livekit/sfu";
> +    environment = lib.mkOption {
> +      type = lib.types.submodule { freeformType = lib.types.attrsOf lib.types.str; };

```suggestion
      type = with lib.types; submodule {
        freeformType =attrsOf str;
        options = {
          # any defaults we'd like to preset? or options we'd like to document?
        };
      };
```
