From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] WIP: gobject-introspection: Support cross
Date: Mon, 25 May 2020 21:14:00 +0000
Message-ID: <88222.rc430075944@nixpkgs.nixlore.dev>
In-Reply-To: <88222.rc429129935@nixpkgs.nixlore.dev>
References: <88222@nixpkgs.nixlore.dev> <88222.rc429129935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88222#discussion_r430075944
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -11947,11 +11947,22 @@ in
> [...]
>  
> -  gobject-introspection = callPackage ../development/libraries/gobject-introspection {
> +  gobject-introspection-full-classic = callPackage ../development/libraries/gobject-introspection {
>      nixStoreDir = config.nix.storeDir or builtins.storeDir;
>      inherit (darwin) cctools;
>    };
>  
> +  gobject-introspection-py-tools = gobject-introspection-full-classic.override {

That's fine, but we will need the wrapper anyways to combine the build platform py tools with host platform everything else.
