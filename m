From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [WIP] Port switch-to-configuration script to Python
Date: Sun, 14 Oct 2018 08:00:13 +0000
Message-ID: <48378.rc224983451@nixpkgs.nixlore.dev>
In-Reply-To: <48378.patch.40c866e763e3@nixpkgs.nixlore.dev>
References: <48378@nixpkgs.nixlore.dev> <48378.patch.40c866e763e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48378#discussion_r224983451
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/switch-to-configuration.py b/nixos/modules/system/activation/switch-to-configuration.py
> @@ -0,0 +1,604 @@
> [...]
> +                    reload_if_changed = bool_is_true(unit_info.get('X-ReloadIfChanged', 'no'))
> +                    restart_if_changed = bool_is_true(unit_info.get('X-RestartIfChanged', 'yes'))
> +                    refuse_manual_stop = bool_is_true(unit_info.get('RefuseManualStop', 'no'))
> +                    stop_if_changed = bool_if_true(unit_info.get('X-StopIfChanged', 'yes'))
> +
> +                    if reload_if_changed:
> +                        transitions.reload_unit(unit)
> +                    elif !restart_if_changed or refuse_manual_stop:

This is not valid python syntax.
