From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modules/services/hardware/u2f: init
Date: Sun, 26 Nov 2017 10:44:15 +0000
Message-ID: <32069.rc153066088@nixpkgs.nixlore.dev>
In-Reply-To: <32069.patch.2a856ffe1475@nixpkgs.nixlore.dev>
References: <32069@nixpkgs.nixlore.dev> <32069.patch.2a856ffe1475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32069#discussion_r153066088
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/u2f.nix b/nixos/modules/services/hardware/u2f.nix
> @@ -0,0 +1,31 @@
> [...]
> +      name = "u2f-udev-rules";
> +      preferLocalBuild = true;
> +      phases = [ "installPhase" ];
> +      installPhase = ''
> +        mkdir -p $out/etc/udev/rules.d
> +        ln -s ${pkgs.libu2f-host}/lib/udev/rules.d/70-u2f.rules $out/etc/udev/rules.d/70-u2f.rules
> +      '';
> +    });

Why not ```services.udev.packages = [ pkgs.libu2f-host ];```? To save disk space?
