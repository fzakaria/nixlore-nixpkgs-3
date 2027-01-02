From: "telans" <telans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] shoko: 5.3.3 -> 6.0.1; shoko-webui: 2.5.9 -> 2.6.1; luarenamer: 5.10.1 -> 6.4.4+abstr.6.0.1
Date: Sat, 02 Jan 2027 10:30:11 +0000
Message-ID: <608900.rc5121936499@nixpkgs.nixlore.dev>
In-Reply-To: <608900.rc5114450889@nixpkgs.nixlore.dev>
References: <608900@nixpkgs.nixlore.dev> <608900.rc5114450889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608900#discussion_r5121936499
X-GitHub-Login: telans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270102103011.pec7EycdQYOW2DqerUCtnoQF0ZLjQbZeISoN7_wG6Og@z>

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

Sorry, I should have mentioned this doesn't work either because it's overwritten by the dotnet builder back to 6.4.4.6 (instead of 6.4.4+abstr.6.0.1)

https://github.com/NixOS/nixpkgs/blob/9b7b6359e4d865c410040f3d602aed8fd38c765b/pkgs/build-support/dotnet/build-dotnet-module/default.nix#L155

Makes me wonder if that module should defer if the variable is already set rather than always reassigning
