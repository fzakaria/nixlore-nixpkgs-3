From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [WIP] Port switch-to-configuration script to Python
Date: Sun, 14 Oct 2018 08:47:03 +0000
Message-ID: <48378.rc224984826@nixpkgs.nixlore.dev>
In-Reply-To: <48378.patch.40c866e763e3@nixpkgs.nixlore.dev>
References: <48378@nixpkgs.nixlore.dev> <48378.patch.40c866e763e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48378#discussion_r224984826
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/switch-to-configuration.py b/nixos/modules/system/activation/switch-to-configuration.py
> @@ -0,0 +1,603 @@
> [...]
> +        boot:         make the configuration the boot default
> +        test:         activate the configuration, but don\'t make it the boot default
> +        dry-activate: show what would be done if this configuration were activated
> +    """.format(prog=sys.argv[0])
> +    print_err(msg)
> +    sys.exit(1)
> +
> +def die(why: str):

Functions should also always have a return type also if it its `None`. Otherwise the type check is skipped if a function does not have any typed arguments.
