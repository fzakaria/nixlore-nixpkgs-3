From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boost: Clean, reducing duplication
Date: Sat, 30 Dec 2017 23:37:44 +0000
Message-ID: <33188.rc159131267@nixpkgs.nixlore.dev>
In-Reply-To: <33188.patch.76b590405a3e@nixpkgs.nixlore.dev>
References: <33188@nixpkgs.nixlore.dev> <33188.patch.76b590405a3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33188#discussion_r159131267
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/boost/generic.nix b/pkgs/development/libraries/boost/generic.nix
> @@ -46,86 +50,53 @@ let
> [...]
> -           else
> -             "";
> +  cflags = concatStringsSep " "
> +    (optional (enablePIC) "-fPIC" ++
> +     optional (enableExceptions) "-fexceptions");
>  
> -  withToolset = stdenv.lib.optionalString (toolset != null) "--with-toolset=${toolset}";
> +  cxxflags = optionalString (enablePIC) "-fPIC";

You should be able to drop all PIC handling, "fixed" by hardening ages ago
