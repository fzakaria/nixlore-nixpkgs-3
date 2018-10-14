From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [WIP] Port switch-to-configuration script to Python
Date: Sun, 14 Oct 2018 20:05:25 +0000
Message-ID: <48378.rc225006811@nixpkgs.nixlore.dev>
In-Reply-To: <48378.patch.40c866e763e3@nixpkgs.nixlore.dev>
References: <48378@nixpkgs.nixlore.dev> <48378.patch.40c866e763e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48378#discussion_r225006811
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/switch-to-configuration.py b/nixos/modules/system/activation/switch-to-configuration.py
> @@ -0,0 +1,611 @@
> [...]
> +        print_err("the following new units were started: ", ", ".join(sorted(new)))
> +
> +    if len(failed) > 0:
> +        print_err("warning: the following units failed: ", ", ".join(sorted(failed)))
> +        for unit in failed:
> +            print_err('')
> +            cmd = "COLUMNS=1000 @systemd@/bin/systemctl status --no-pager '{unit}' >&2".format(unit=unit)
> +            subprocess.check_call(cmd, shell=True)

When displaying error message you probably don't want to fail half-way: 
```diff
- subprocess.check_call(cmd, shell=True) 
+ subprocess.call(cmd, shell=True) 
```
