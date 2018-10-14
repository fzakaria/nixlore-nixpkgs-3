From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [WIP] Port switch-to-configuration script to Python
Date: Sun, 14 Oct 2018 17:55:42 +0000
Message-ID: <48378.rc225002213@nixpkgs.nixlore.dev>
In-Reply-To: <48378.patch.40c866e763e3@nixpkgs.nixlore.dev>
References: <48378@nixpkgs.nixlore.dev> <48378.patch.40c866e763e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48378#discussion_r225002213
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/switch-to-configuration.py b/nixos/modules/system/activation/switch-to-configuration.py
> @@ -0,0 +1,611 @@
> [...]
> +            incompatible with the current configuration.  The new configuration
> +            won\'t take effect until you reboot the system.
> +        """)
> +        sys.exit(100)
> +
> +    # Ignore SIGHUP so that we're not killed if we're running on (say)
> +    # virtual console 1 and we restart the "tty1" unit.
> +    signal.signal(signal.SIGPIPE, signal.SIG_IGN)

SIGHUP (according to the comment) or SIGPIPE (according to the code) ?
