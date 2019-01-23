From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vmware-horizon-client: init at 4.10.0-11053294
Date: Wed, 23 Jan 2019 11:35:35 +0000
Message-ID: <54260.rc250157383@nixpkgs.nixlore.dev>
In-Reply-To: <54260.patch.2bd96d1878da@nixpkgs.nixlore.dev>
References: <54260@nixpkgs.nixlore.dev> <54260.patch.2bd96d1878da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54260#discussion_r250157383
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/remote/vmware-horizon-client/default.nix b/pkgs/applications/networking/remote/vmware-horizon-client/default.nix
> @@ -0,0 +1,117 @@
> [...]
> +
> +    vmwareBundle64 = fetchurl {
> +        url = https://download3.vmware.com/software/view/viewclients/CART19FQ4/VMware-Horizon-Client-4.10.0-11053294.x64.bundle;
> +        sha256 = "21617d8223aad7d282967b07dbf09ec5d5dd389d706063c0b791b20bdfe425bb";
> +    };
> +
> +    vmwareBundleUnpacker = fetchurl {
> +        url = https://sources.gentoo.org/cgi-bin/viewvc.cgi/gentoo-x86/eclass/vmware-bundle.eclass;

Is this url guaranteed to be stable when gentoo updates this file ?
