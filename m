From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/qemu-vm: Option to use squashfs Nix store closure instead of virtfs access to host's store
Date: Mon, 06 Jul 2020 21:35:49 +0000
Message-ID: <72354.rc450492465@nixpkgs.nixlore.dev>
In-Reply-To: <72354.patch.483393db4365@nixpkgs.nixlore.dev>
References: <72354@nixpkgs.nixlore.dev> <72354.patch.483393db4365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72354#discussion_r450492465
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/qemu-private-store.nix b/nixos/tests/qemu-private-store.nix
> @@ -0,0 +1,24 @@
> [...]
> +    start_all()
> +    shared.wait_for_unit("multi-user.target")
> +    private.wait_for_unit("multi-user.target")
> +
> +    shared.succeed("[[ $(mount | grep -c virt) -gt 0 ]]")
> +    private.succeed("[[ $(mount | grep -c virt) -eq 0 ]]")
> +  '';
> +})

New tests are great!

Optionally, maybe also add a copy of this test that exercises the default `virtualisation.shareNixStore = false;`?
