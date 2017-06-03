From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] autorandr: 855c18b -> 1.1
Date: Sat, 03 Jun 2017 12:25:54 +0000
Message-ID: <26296.rc119985731@nixpkgs.nixlore.dev>
In-Reply-To: <26296.rc119959039@nixpkgs.nixlore.dev>
References: <26296@nixpkgs.nixlore.dev> <26296.rc119959039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26296#discussion_r119985731
X-GitHub-Login: ghost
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

@Mic92 After a better testing it seems that the rule you suggested doesn't execute at every monitor replug (which is desired behaviour). Insisting on my rule line then and reopening PR... https://github.com/phillipberndt/autorandr/issues/61#issuecomment-305955669
