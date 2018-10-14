From: "bgamari" <bgamari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [WIP] Port switch-to-configuration script to Python
Date: Sun, 14 Oct 2018 08:32:00 +0000
Message-ID: <48378.rc224984413@nixpkgs.nixlore.dev>
In-Reply-To: <48378.rc224982815@nixpkgs.nixlore.dev>
References: <48378@nixpkgs.nixlore.dev> <48378.rc224982815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48378#discussion_r224984413
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/switch-to-configuration.py b/nixos/modules/system/activation/switch-to-configuration.py
> @@ -0,0 +1,604 @@
> [...]
> +        new_unit_file = "{out}/etc/systemd/system/{unit}".format(unit=base_unit, out=out)
> +
> +        # Detect template instances.
> +        m = re.match(r"^(.*)@[^\.]*\.(.*)$", unit)
> +        if not os.path.exists(prev_unit_file) \
> +           and not os.path.exists(new_unit_file) \
> +           and m is not None
> +            baseUnit = "%s@%s" % (m.group(1), m.group(1))

Good catch!
