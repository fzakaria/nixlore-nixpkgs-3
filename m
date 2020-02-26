From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cage: init
Date: Wed, 26 Feb 2020 21:30:17 +0000
Message-ID: <80561.rc384777860@nixpkgs.nixlore.dev>
In-Reply-To: <80561.rc383606043@nixpkgs.nixlore.dev>
References: <80561@nixpkgs.nixlore.dev> <80561.rc383606043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80561#discussion_r384777860
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/wayland/cage.nix b/nixos/modules/services/wayland/cage.nix
> @@ -0,0 +1,82 @@
> [...]
> +    security.pam.services.cage.text = ''
> +      auth    required pam_unix.so nullok
> +      account required pam_unix.so
> +      session required pam_unix.so
> +      session required ${pkgs.systemd}/lib/security/pam_systemd.so
> +    '';
> +
> +    systemd.targets.graphical.wants = [ "cage@tty1.service" ];

I was able to reproduce this with your code in a qemu VM as well - it seems systemd tries to start both `cage@tty1.service` and `cage@graphical.service`:

```
Feb 26 21:27:20 nixos systemd[1]: Started Login Service.
Feb 26 21:27:20 nixos systemd[1]: Reached target Multi-User System.
Feb 26 21:27:20 nixos systemd[1]: Started cage@graphical.service.
Feb 26 21:27:20 nixos systemd[1]: Started cage@tty1.service.
Feb 26 21:27:20 nixos systemd[1]: Reached target Graphical Interface.
Feb 26 21:27:20 nixos systemd[1]: Startup finished in 3.598s (kernel) + 4.674s (userspace) = 8.273s.
Feb 26 21:27:20 nixos systemd[730]: cage@graphical.service: Failed to set up standard input: No such file or directory
Feb 26 21:27:20 nixos systemd[730]: cage@graphical.service: Failed at step STDIN spawning /nix/store/9hf8zn44ji5xilkmdl7xr3s87ma7vlr3-cage-unstable-2020-01-18/bin/cage: No such file or directory
Feb 26 21:27:20 nixos systemd[1]: cage@graphical.service: Main process exited, code=exited, status=208/STDIN
Feb 26 21:27:20 nixos systemd[1]: cage@graphical.service: Failed with result 'exit-code'.
```
