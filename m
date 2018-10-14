From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [WIP] Port switch-to-configuration script to Python
Date: Sun, 14 Oct 2018 18:07:22 +0000
Message-ID: <48378.rc225002590@nixpkgs.nixlore.dev>
In-Reply-To: <48378.patch.40c866e763e3@nixpkgs.nixlore.dev>
References: <48378@nixpkgs.nixlore.dev> <48378.patch.40c866e763e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48378#discussion_r225002590
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/switch-to-configuration.py b/nixos/modules/system/activation/switch-to-configuration.py
> @@ -0,0 +1,611 @@
> [...]
> +            units = read_if_exists(fname, "").split('\n')
> +            return { UnitName(unit) for unit in units }
> +
> +        self.to_stop = set()
> +        self.to_skip = set()
> +        self.to_start = read_unit_list(start_list_file)
> +        self.to_restart = read_unit_list(restart_list_file)
> +        self.to_reload = read_unit_list(reload_list_file)

Shouldn't it be START_UNIT_FILE (line 16) and so on ?
