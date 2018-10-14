From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [WIP] Port switch-to-configuration script to Python
Date: Sun, 14 Oct 2018 07:26:11 +0000
Message-ID: <48378.rc224982603@nixpkgs.nixlore.dev>
In-Reply-To: <48378.patch.40c866e763e3@nixpkgs.nixlore.dev>
References: <48378@nixpkgs.nixlore.dev> <48378.patch.40c866e763e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48378#discussion_r224982603
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/switch-to-configuration.py b/nixos/modules/system/activation/switch-to-configuration.py
> @@ -0,0 +1,604 @@
> [...]
> +
> +# To be robust against interruption, record what units need to be started etc.
> +startListFile = "/run/systemd/start-list"
> +restartListFile = "/run/systemd/restart-list"
> +reloadListFile = "/run/systemd/reload-list"
> +
> +def die_with_usage():
> +    print("""

consider a function `error` which calls print with `file=stderr`
https://stackoverflow.com/questions/5574702/how-to-print-to-stderr-in-python
