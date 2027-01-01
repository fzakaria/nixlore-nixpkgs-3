From: "nanoyaki" <nanoyaki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] shoko: 5.3.3 -> 6.0.1; shoko-webui: 2.5.9 -> 2.6.1; luarenamer: 5.10.1 -> 6.4.4+abstr.6.0.1
Date: Fri, 01 Jan 2027 17:46:28 +0000
Message-ID: <608900.rc5118024991@nixpkgs.nixlore.dev>
In-Reply-To: <608900.rc5114450889@nixpkgs.nixlore.dev>
References: <608900@nixpkgs.nixlore.dev> <608900.rc5114450889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608900#discussion_r5118024991
X-GitHub-Login: nanoyaki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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

Woops! It should be the following instead, sorry 😅


```suggestion
  versionForDotnet = lib.head (lib.splitString "+" finalAttrs.version);
```
