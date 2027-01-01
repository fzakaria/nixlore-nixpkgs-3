From: "nanoyaki" <nanoyaki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] shoko: 5.3.3 -> 6.0.1, associated changes
Date: Fri, 01 Jan 2027 03:27:46 +0000
Message-ID: <608900.rc5114450889@nixpkgs.nixlore.dev>
In-Reply-To: <608900.patch.ece2e9b35941@nixpkgs.nixlore.dev>
References: <608900@nixpkgs.nixlore.dev> <608900.patch.ece2e9b35941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608900#discussion_r5114450889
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

```suggestion
  # The tag ends in the version of Shoko.Abstractions it was built for. Without
  # this, Shoko reads that as part of the version and sees a development build.
  env.versionForDotnet = lib.head (lib.splitString "+" finalAttrs.version);
```
