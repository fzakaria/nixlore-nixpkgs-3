From: "edude03" <edude03@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] WIP: Add frakti to run kubernetes pods in KVM
Date: Sat, 08 Jul 2017 15:33:01 +0000
Message-ID: <21966.rc126284429@nixpkgs.nixlore.dev>
In-Reply-To: <21966.patch.d0a552bf8c7f@nixpkgs.nixlore.dev>
References: <21966@nixpkgs.nixlore.dev> <21966.patch.d0a552bf8c7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21966#discussion_r126284429
X-GitHub-Login: edude03
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/hyperd.nix b/nixos/modules/virtualisation/hyperd.nix
> @@ -0,0 +1,145 @@
> [...]
> +#        chmod 755 /var/lib/libvirt
> +#        chmod 755 /var/lib/libvirt/dnsmasq
> +
> +      ''; # */
> +
> +      serviceConfig = {
> +        ExecStart = ''
> +          @${pkgs.hyperd}/bin/hyperd \

I had to remove the `@` symbol here, not sure what it does but with it in place, I'd get an error saying logtostrerr is not in $PATH, removing that option would cause `-v=0` not in path etc
