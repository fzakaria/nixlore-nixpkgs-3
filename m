From: "bgamari" <bgamari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [WIP] Port switch-to-configuration script to Python
Date: Mon, 15 Oct 2018 15:39:00 +0000
Message-ID: <48378.rc225214888@nixpkgs.nixlore.dev>
In-Reply-To: <48378.rc225002213@nixpkgs.nixlore.dev>
References: <48378@nixpkgs.nixlore.dev> <48378.rc225002213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48378#discussion_r225214888
X-GitHub-Login: bgamari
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

That is a good question; unfortunately this inconsistency was also present in the Perl implementation. I suspect we would want SIGHUP here.
