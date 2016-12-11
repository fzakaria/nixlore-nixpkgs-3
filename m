From: "spinus" <spinus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/keystone: init at liberty version
Date: Sun, 11 Dec 2016 11:10:20 +0000
Message-ID: <20905.rc91853542@nixpkgs.nixlore.dev>
In-Reply-To: <20905.rc91845958@nixpkgs.nixlore.dev>
References: <20905@nixpkgs.nixlore.dev> <20905.rc91845958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20905#discussion_r91853542
X-GitHub-Login: spinus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/openstack/common.nix b/nixos/modules/virtualisation/openstack/common.nix
> @@ -0,0 +1,49 @@
> [...]
> +    sed -i "s/${secretOption.pattern}/${getSecret secretOption}/g" ${filename}
> +    '';
> +
> +  # This generates an option that can be used to declare secrets which
> +  # can be stored in the nix store, or not. A pattern is written in
> +  # the nix store to represent the secret. The pattern can
> +  # then be overwritten with the value of the secret at runtime.
> +  mkSecretOption = {name, description ? ""}:

I'm not sure it's worth, even if we fix it here, some values might break the application config files itself (this is probably application specific).
