From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] WIP: gobject-introspection: Support cross
Date: Mon, 25 May 2020 16:24:03 +0000
Message-ID: <88222.rc430009609@nixpkgs.nixlore.dev>
In-Reply-To: <88222.rc429129935@nixpkgs.nixlore.dev>
References: <88222@nixpkgs.nixlore.dev> <88222.rc429129935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88222#discussion_r430009609
X-GitHub-Login: matthewbauer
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

I don’t think we should make that distinction if it’s not made by gobject introspection. IIUC things that consume gir also produce gir without much distinction.
