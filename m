From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/lact: fix declarative settings
Date: Mon, 28 Dec 2026 00:43:03 +0000
Message-ID: <606606.rc5069354125@nixpkgs.nixlore.dev>
In-Reply-To: <606606.rc5062206754@nixpkgs.nixlore.dev>
References: <606606@nixpkgs.nixlore.dev> <606606.rc5062206754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606606#discussion_r5069354125
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
> @@ -122,6 +117,9 @@
>  
>  - `services.openssh` now generates an ECDSA NIST P-384 host key at {file}`/etc/ssh/ssh_host_ecdsa_nistp384_key` by default.
>  
> +- [](#opt-services.lact.settings) now sets `daemon.admin_group` to `"wheel"` by default, so members of `wheel` can control the LACT daemon when settings are declared. Set `daemon.admin_group` to use another group.
> +  The generated {file}`/etc/lact/config.yaml` is now writable. Changes made through the GUI apply until the next activation or reboot, when the declared settings are restored.

Would it be better to remove or have something like [services.adguardhome.mutableSettings](https://search.nixos.org/options?channel=unstable&query=adguardhome&type=options#show=option%253Aservices.adguardhome.mutableSettings)? It's not a make-or-break for me, just seems nice to have when experimenting with values instead of having to mv the config file.
