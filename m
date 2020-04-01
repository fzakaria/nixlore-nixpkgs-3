From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] WIP: nixos/vagrant-virtualbox-image: init
Date: Wed, 01 Apr 2020 08:04:27 +0000
Message-ID: <76071.rc401427732@nixpkgs.nixlore.dev>
In-Reply-To: <76071.patch.686125dbf9e1@nixpkgs.nixlore.dev>
References: <76071@nixpkgs.nixlore.dev> <76071.patch.686125dbf9e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76071#discussion_r401427732
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/vagrant-virtualbox-image.nix b/nixos/modules/virtualisation/vagrant-virtualbox-image.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +      # 3. add the exported VM files
> +      tar xvf ${config.system.build.virtualBoxOVA}/*.ova
> +
> +      # 4. move the ovf to the fixed location
> +      mv *.ovf box.ovf
> +
> +      # TODO: fix the checksum file instead of removing it

How is it computed?
