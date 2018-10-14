From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [WIP] Port switch-to-configuration script to Python
Date: Sun, 14 Oct 2018 07:29:58 +0000
Message-ID: <48378.rc224982693@nixpkgs.nixlore.dev>
In-Reply-To: <48378.patch.40c866e763e3@nixpkgs.nixlore.dev>
References: <48378@nixpkgs.nixlore.dev> <48378.patch.40c866e763e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48378#discussion_r224982693
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/switch-to-configuration.py b/nixos/modules/system/activation/switch-to-configuration.py
> @@ -0,0 +1,604 @@
> [...]
> +if os.environ.get('NIXOS_NO_SYNC') != "1":
> +    subprocess.checkCall(["@coreutils@/bin/sync", "-f", "/nix/store"])
> +
> +if action == "boot":
> +    sys.exit(0)
> +
> +# Check if we can activate the new configuration.
> +oldVersion = read_if_exists("/run/current-system/init-interface-version", otherwise="")

lower_case_with_underscores
