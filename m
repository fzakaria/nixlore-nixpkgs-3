From: "kloenk" <kloenk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/grub: support initrd secrets
Date: Fri, 05 Jun 2020 08:52:58 +0000
Message-ID: <85418.rc435782224@nixpkgs.nixlore.dev>
In-Reply-To: <85418.patch.14eceb59915d@nixpkgs.nixlore.dev>
References: <85418@nixpkgs.nixlore.dev> <85418.patch.14eceb59915d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85418#discussion_r435782224
X-GitHub-Login: kloenk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2009.xml b/nixos/doc/manual/release-notes/rl-2009.xml
> @@ -441,6 +441,20 @@ systemd.services.nginx.serviceConfig.ReadWritePaths = [ "/var/www" ];
> [...]
> +    <para>
> +     The GRUB specific option <option>boot.loader.grub.extraInitrd</option>
> +     has been replaced with the generic option
> +     <option>boot.initrd.secrets</option>. This option creates a secondary
> +     initrd from the specified files, rather than using a manually created
> +     initrd file.
> +
> +     Due to an existing bug with <option>boot.loader.grub.extraInitrd</option>,

I think this is enough so if somebody has an error like mine they have a point to start searching
