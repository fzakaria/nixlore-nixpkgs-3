From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Agda rework
Date: Mon, 20 Apr 2020 15:42:40 +0000
Message-ID: <76653.rc411483324@nixpkgs.nixlore.dev>
In-Reply-To: <76653.rc411421034@nixpkgs.nixlore.dev>
References: <76653@nixpkgs.nixlore.dev> <76653.rc411421034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76653#discussion_r411483324
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/agda.section.md b/doc/languages-frameworks/agda.section.md
> @@ -0,0 +1,80 @@
> [...]
> +```
> +
> +If you want to use a library in your home directory (for instance if it doesn't have a nix derivation or is a development version) then an attribute set can be passed into `agda.withPackages` with the following arguments:
> +
> +```
> +agda.withPackages {
> +  pkgs = [ agda.standard-library ];
> +  homeLibraries = "path/to/my/package.agda-lib";

Sorry I was a bit busy. I've tested this in a nix-shell with a default agda and I get the same error. Somewhere in the 2.6.0.1 to 2.6.1 change there was a change from putting interface files next to the original and putting them all in a _build directory. The build directory should go at the base of the current library you are working and next to the file otherwise, however it seems on nix, agda tries to put _build in /nix/store for some unknown reason (this only happens when you are not working in a library, which I think is why I hadn't noticed it.

I'll make an issue on agda for this and suggest we put on --local-interfaces for now on these tests?
