From: "jokogr" <jokogr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] syncthing: Fix systemd service
Date: Thu, 27 Dec 2018 19:12:16 +0000
Message-ID: <52852.rc244210650@nixpkgs.nixlore.dev>
In-Reply-To: <52852.rc244190139@nixpkgs.nixlore.dev>
References: <52852@nixpkgs.nixlore.dev> <52852.rc244190139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52852#discussion_r244210650
X-GitHub-Login: jokogr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/syncthing.nix b/nixos/modules/services/networking/syncthing.nix
> @@ -120,9 +120,9 @@ in {
>        allowedUDPPorts = [ 21027 ];
>      };
>  
> -    systemd.packages = [ pkgs.syncthing ];
> +    systemd.packages = [ pkgs.syncthing.out pkgs.syncthing.bin ];

> So there won't be any problems with removing that (and `pkgs.syncthing.out = pkgs.syncthing`)

I am afraid this is not correct, from my tests it is more like `pkgs.syncthing.bin = pkgs.syncthing`. 

My impression is that `buildGoPackage` in `pkgs/development/go-modules/generic/default.nix` sets

```
 outputs = args.outputs or [ "bin" "out" ];
```

so the first output ("bin") is picked when output is not defined (a.k.a. `pkgs.syncthing`).

So, we have to explicitly declare the "out" output in the `systemd.packages` and then again we are missing a reference to the other output, which contains binaries.
