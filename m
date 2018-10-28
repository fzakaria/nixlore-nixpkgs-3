From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [WIP] Port switch-to-configuration script to Python
Date: Sun, 28 Oct 2018 18:28:42 +0000
Message-ID: <48378.rc228759223@nixpkgs.nixlore.dev>
In-Reply-To: <48378.rc228756206@nixpkgs.nixlore.dev>
References: <48378@nixpkgs.nixlore.dev> <48378.rc228756206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48378#discussion_r228759223
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/switch-to-configuration.py b/nixos/modules/system/activation/switch-to-configuration.py
> @@ -0,0 +1,612 @@
> [...]
> +    new = []
> +    active_new = get_active_units()
> +    for unit, state in active_new.items():
> +        if state.state == 'failed':
> +            failed.append(unit)
> +        elif state.state == 'auto-restart':
> +            # A unit in auto-restart state is a failure *if* it previously failed to start
> +            lines = subprocess.check_output(['systemd@/bin/systemctl', 'show', unit])

yes.
