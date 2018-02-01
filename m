From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xautolock: fix default defaults/examples, add assertions
Date: Thu, 01 Feb 2018 13:46:28 +0000
Message-ID: <34470.rc165359108@nixpkgs.nixlore.dev>
In-Reply-To: <34470.rc165242380@nixpkgs.nixlore.dev>
References: <34470@nixpkgs.nixlore.dev> <34470.rc165242380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34470#discussion_r165359108
X-GitHub-Login: WilliButz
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

@sifmelcara as far as I know this would not work just like that, as the `-x` flag checks if the following 'file' exists and is executable (see `man bash`). `"poweroff"` itself is neither a file nor executable in that context and therefore the condition would evaluate to false:
```
if [[ -x poweroff ]]; then echo "it works"; else echo "it doesn't work"; fi
```
On the other hand, this would work if `poweroff` was replaced with `"$(which poweroff)"` in the condition.
I think that changing the module to expect absolute paths wouldn't be much of a problem as the message in the assertion should give enough information on why the evaluation failed for someone who has something like `"poweroff"` in the config.
