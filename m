From: "bgamari" <bgamari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [WIP] Port switch-to-configuration script to Python
Date: Sun, 14 Oct 2018 08:37:27 +0000
Message-ID: <48378.rc224984561@nixpkgs.nixlore.dev>
In-Reply-To: <48378.rc224982702@nixpkgs.nixlore.dev>
References: <48378@nixpkgs.nixlore.dev> <48378.rc224982702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48378#discussion_r224984561
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/switch-to-configuration.py b/nixos/modules/system/activation/switch-to-configuration.py
> @@ -0,0 +1,604 @@
> [...]
> +
> +# Ignore SIGHUP so that we're not killed if we're running on (say)
> +# virtual console 1 and we restart the "tty1" unit.
> +import signal
> +signal.signal(signal.SIGPIPE, signal.SIG_IGN)
> +
> +def get_active_units():
> +    import dbus

I was somewhat intentionally leaving this here to allow for the possibility of disabling the dbus logic for ease of cross-compilation. However, `dbus-python` is pretty easy to cross so it seems this was unnecessary.
