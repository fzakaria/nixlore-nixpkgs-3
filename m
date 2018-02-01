From: "sifmelcara" <sifmelcara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xautolock: fix default defaults/examples, add assertions
Date: Thu, 01 Feb 2018 12:34:10 +0000
Message-ID: <34470.rc165343075@nixpkgs.nixlore.dev>
In-Reply-To: <34470.rc165242380@nixpkgs.nixlore.dev>
References: <34470@nixpkgs.nixlore.dev> <34470.rc165242380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34470#discussion_r165343075
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/xautolock.nix b/nixos/modules/services/x11/xautolock.nix
> @@ -131,6 +129,12 @@ in
>            assertion = cfg.killer != null -> cfg.killtime >= 10;
>            message = "killtime has to be at least 10 minutes according to `man xautolock`";
>          }
> -      ];
> +      ] ++ (lib.flip map [ "locker" "notifier" "nowlocker" "killer" ]
> +        (option:
> +        {
> +          assertion = cfg."${option}" != null -> builtins.substring 0 1 cfg."${option}" == "/";

Maybe there are some users already happily use xautolock service by setting `locker = "poweroff"`. If we only allow absolute path, this PR will force them to change their `configuration.nix`.
Also there is no downside if we uses `if [[ -x ${cfg."${option}"} ]]` to check if the value is an executable or not, right?
However, I think you are right and this is just a subtle improvement. The service will still work fine without the executable testing technique.
