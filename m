From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] autorandr: 855c18b -> 1.1
Date: Fri, 02 Jun 2017 21:51:04 +0000
Message-ID: <26296.rc119959039@nixpkgs.nixlore.dev>
In-Reply-To: <26296.patch.5c9f0d00c381@nixpkgs.nixlore.dev>
References: <26296@nixpkgs.nixlore.dev> <26296.patch.5c9f0d00c381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26296#discussion_r119959039
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/autorandr.nix b/nixos/modules/services/misc/autorandr.nix
> @@ -22,22 +22,16 @@ in {
> [...]
> -        Type = "oneshot";
> -        RemainAfterExit = false;
> -      };
>        wantedBy = [ "sleep.target" ];
>      };
>  
> +    services.udev.extraRules = ''
> +      ACTION=="change", SUBSYSTEM=="drm", RUN+="${pkgs.bash}/bin/sh -c '${pkgs.systemd}/bin/systemctl is-active -q graphical.target && ${pkgs.systemd}/bin/systemctl start autorandr.service'"

```
ACTION=="change", SUBSYSTEM=="drm", TAG+="systemd", ENV{SYSTEMD_WANTS}="autorandr.service"
```
