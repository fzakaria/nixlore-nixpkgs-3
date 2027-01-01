From: "telans" <telans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] shoko: 5.3.3 -> 6.0.1; shoko-webui: 2.5.9 -> 2.6.1; luarenamer: 5.10.1 -> 6.4.4+abstr.6.0.1
Date: Fri, 01 Jan 2027 11:42:56 +0000
Message-ID: <608900.rc5116349007@nixpkgs.nixlore.dev>
In-Reply-To: <608900.rc5114450889@nixpkgs.nixlore.dev>
References: <608900@nixpkgs.nixlore.dev> <608900.rc5114450889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608900#discussion_r5116349007
X-GitHub-Login: telans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270101114256.pNBp4utTN9SWGWKYNBLpNJm5WxRaQ4C9SfOASyTw7ys@z>

> diff --git a/pkgs/by-name/lu/luarenamer/package.nix b/pkgs/by-name/lu/luarenamer/package.nix
> @@ -5,35 +5,42 @@
> [...]
>    nugetDeps = ./deps.json;
>    projectFile = "LuaRenamer/LuaRenamer.csproj";
>  
> +  # The tag ends in the version of Shoko.Abstractions it was built for. Without
> +  # this, Shoko reads that as part of the version and sees a development build.
> +  preConfigure = ''
> +    versionForDotnet=${lib.head (lib.splitString "+" finalAttrs.version)}
> +  '';

This doesn't evaluate due to:
```
error: The `env` attribute set cannot contain any attributes passed to derivation. The following attributes are overlapping:
         - versionForDotnet: in `env`: "6.4.4"; in derivation arguments: "6.4.4.6"
```

`renode` sets it in dotnetFlags, and later unsets the variable from buildDotnetModule in preBuild, but I think what I'm doing is cleaner. Let me know if you think otherwise.
 https://github.com/NixOS/nixpkgs/blob/177b0ed119d31b3203ccd1f76144982cbde7a76d/pkgs/by-name/re/renode/package.nix#L104

It's also used in preBuild here, so I just moved it from preConfigure to preBuild to match them (no build change). https://github.com/NixOS/nixpkgs/blob/9b7b6359e4d865c410040f3d602aed8fd38c765b/pkgs/by-name/ss/ss14-launcher/package.nix#L83
