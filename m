From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Barco clickshare
Date: Sun, 12 May 2019 21:39:57 +0000
Message-ID: <59891.rc283155987@nixpkgs.nixlore.dev>
In-Reply-To: <59891.patch.b38bdf6d2fad@nixpkgs.nixlore.dev>
References: <59891@nixpkgs.nixlore.dev> <59891.patch.b38bdf6d2fad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59891#discussion_r283155987
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/clickshare.nix b/nixos/modules/programs/clickshare.nix
> @@ -0,0 +1,27 @@
> [...]
> +  config = lib.modules.mkIf config.programs.clickshare-csc1.enable {
> +    environment.systemPackages = [ clicksharePkg ];
> +    services.udev.packages = [ clicksharePkg ];
> +    users.groups.clickshare =
> +      # The package brings a udev rule file with a group name.
> +      # This module has to define that group.
> +      # We check for a name mismatch here:
> +      assert clicksharePkg.usersGroup=="clickshare";

Why do we check this here?
How can a user of the module redefine `usersGroup` by accident? :confused:
