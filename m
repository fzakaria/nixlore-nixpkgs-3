From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] machinectl compliant NixOS installation
Date: Thu, 12 Sep 2019 10:58:54 +0000
Message-ID: <67232.rc323678853@nixpkgs.nixlore.dev>
In-Reply-To: <67232.patch.db9b5f552522@nixpkgs.nixlore.dev>
References: <67232@nixpkgs.nixlore.dev> <67232.patch.db9b5f552522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67232#discussion_r323678853
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/systemd-machinectl.nix b/nixos/tests/systemd-machinectl.nix
> @@ -0,0 +1,52 @@
> [...]
> +  container = { ... }: {
> +    boot.isContainer = true;
> +
> +    # use networkd to obtain systemd network setup
> +    networking.useNetworkd = true;
> +
> +    # systemd-nspawn expects /sbin/init
> +    boot.loader.initScript.enable = true;

(Not important for merging this) do we perhaps want to make a `./modules/profiles/machinectl.nix` that enables this `initScript.enable` option?
