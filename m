From: "jokogr" <jokogr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] syncthing: Fix systemd service
Date: Thu, 27 Dec 2018 20:07:36 +0000
Message-ID: <52852.rc244218314@nixpkgs.nixlore.dev>
In-Reply-To: <52852.rc244190139@nixpkgs.nixlore.dev>
References: <52852@nixpkgs.nixlore.dev> <52852.rc244190139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52852#discussion_r244218314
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

ok, good thing I understood `out` well.

Now, I agree that binaries are not needed in `systemd.packages`, but if I leave `syncthing.bin` out, then it is not referred anywhere else, so it is not installed. This is why I kept it.

Other approaches would be:

1. To include bin in `environment.systemPackages`.
2. To include bin in `system.extraDependencies` as mentioned in motivation.
3. To move the systemd files to $bin as suggested by @Mic92.

Personally I find 2 the most elegant, but it is mentioned that this option is primarily used by the installation tests. In the end, I will follow @Mic92's suggestion.
