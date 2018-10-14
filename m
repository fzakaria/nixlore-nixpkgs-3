From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [WIP] Port switch-to-configuration script to Python
Date: Sun, 14 Oct 2018 20:14:05 +0000
Message-ID: <48378.rc225007078@nixpkgs.nixlore.dev>
In-Reply-To: <48378.patch.40c866e763e3@nixpkgs.nixlore.dev>
References: <48378@nixpkgs.nixlore.dev> <48378.patch.40c866e763e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48378#discussion_r225007078
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/switch-to-configuration.py b/nixos/modules/system/activation/switch-to-configuration.py
> @@ -0,0 +1,611 @@
> [...]
> +
> +    # Restart changed services (those that have to be restarted rather
> +    # than stopped and started).
> +    if len(transitions.units_to_restart()) > 0:
> +        units = sorted(transitions.units_to_restart())
> +        print_err("restarting the following units: ", ", ".join(units))
> +        if subprocess.call(["@systemd@/bin/systemctl", "restart", "--"] +
> +                           cast(List[str], units)) != 0:

I think `["@systemd@/bin/systemctl", "restart", "--"] + list(units)` is a bit easier to read.
