From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] syncthing: Fix systemd service
Date: Sat, 29 Dec 2018 09:28:00 +0000
Message-ID: <52852.rc244472321@nixpkgs.nixlore.dev>
In-Reply-To: <52852.rc244190139@nixpkgs.nixlore.dev>
References: <52852@nixpkgs.nixlore.dev> <52852.rc244190139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52852#discussion_r244472321
X-GitHub-Login: Mic92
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

Now you can use `pkgs.syncthing` again. In future we should get rid of the pointless `out` output of go packages. We had go source code there before, which also didn't made any sense. However migrating from $bin back to $out is a bigger refactoring challenge.
