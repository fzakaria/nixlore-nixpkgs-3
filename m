From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] initial NixOS module for LIRC
Date: Sat, 09 Dec 2017 10:49:34 +0000
Message-ID: <32045.rc155918826@nixpkgs.nixlore.dev>
In-Reply-To: <32045.rc155738401@nixpkgs.nixlore.dev>
References: <32045@nixpkgs.nixlore.dev> <32045.rc155738401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32045#discussion_r155918826
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/lirc.nix b/nixos/modules/services/hardware/lirc.nix
> @@ -0,0 +1,92 @@
> [...]
> +
> +    system.activationScripts.lirc = ''
> +      if ! [ -d /run/lirc ]; then
> +        umask 027
> +        mkdir -p /run/lirc
> +        chown lirc:lirc /run/lirc
> +      fi
> +    '';

Since ```lirc.socket``` creates the directory, my guess is that it overrides what you are doing in the .service.

You probably need to set the following in the .socket definition instead:
```
DirectoryMode = "750";
SocketUser = "lirc";
SocketGroup = "lirc";
```

Then you can get rid of the script.
