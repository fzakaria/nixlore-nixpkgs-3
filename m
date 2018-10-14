From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [WIP] Port switch-to-configuration script to Python
Date: Sun, 14 Oct 2018 07:42:49 +0000
Message-ID: <48378.rc224983040@nixpkgs.nixlore.dev>
In-Reply-To: <48378.rc224982886@nixpkgs.nixlore.dev>
References: <48378@nixpkgs.nixlore.dev> <48378.rc224982886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48378#discussion_r224983040
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/switch-to-configuration.py b/nixos/modules/system/activation/switch-to-configuration.py
> @@ -0,0 +1,604 @@
> [...]
> +out = "@out@"
> +
> +# To be robust against interruption, record what units need to be started etc.
> +startListFile = "/run/systemd/start-list"
> +restartListFile = "/run/systemd/restart-list"
> +reloadListFile = "/run/systemd/reload-list"
> +
> +def die_with_usage():

No, we definitely don't want more legacy python2 code.
