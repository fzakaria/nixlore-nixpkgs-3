From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [WIP] Port switch-to-configuration script to Python
Date: Sun, 14 Oct 2018 07:29:27 +0000
Message-ID: <48378.rc224982683@nixpkgs.nixlore.dev>
In-Reply-To: <48378.patch.40c866e763e3@nixpkgs.nixlore.dev>
References: <48378@nixpkgs.nixlore.dev> <48378.patch.40c866e763e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48378#discussion_r224982683
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/switch-to-configuration.py b/nixos/modules/system/activation/switch-to-configuration.py
> @@ -0,0 +1,604 @@
> [...]
> +
> +# Install or update the bootloader.
> +if action == "switch" or action == "boot":
> +    subprocess.checkCall(["@installBootLoader@", out])
> +
> +# Just in case the new configuration hangs the system, do a sync now.
> +if os.environ.get('NIXOS_NO_SYNC') != "1":
> +    subprocess.checkCall(["@coreutils@/bin/sync", "-f", "/nix/store"])

check_call
