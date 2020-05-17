From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Adds support for infiniband network interfaces
Date: Sun, 17 May 2020 20:20:24 +0000
Message-ID: <74283.rc426300763@nixpkgs.nixlore.dev>
In-Reply-To: <74283.patch.c86c1bd4afc0@nixpkgs.nixlore.dev>
References: <74283@nixpkgs.nixlore.dev> <74283.patch.c86c1bd4afc0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74283#discussion_r426300763
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/infiniband.nix b/nixos/modules/services/networking/infiniband.nix
> @@ -0,0 +1,92 @@
> [...]
> +          mkdir -p $out/lib/udev/rules.d
> +          cp -r . $out/lib/udev/rules.d/
> +        '';
> +      }; in [ patchedUdevRules ];
> +
> +
> +    # This unit is reproduced from "${rdma-core}/lib/systemd/system/rdma-load-modules@.service";
> +    systemd.services."rdma-load-modules@" = {

I recall there were some bugs with template units. Did you verify this does the right thing?
