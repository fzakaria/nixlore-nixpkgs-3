From: "spinus" <spinus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/keystone: init at liberty version
Date: Sun, 11 Dec 2016 01:42:11 +0000
Message-ID: <20905.rc91845958@nixpkgs.nixlore.dev>
In-Reply-To: <20905.patch.54c0bf6d7b7d@nixpkgs.nixlore.dev>
References: <20905@nixpkgs.nixlore.dev> <20905.patch.54c0bf6d7b7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20905#discussion_r91845958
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

oh boy, you really like those nix store passwords, don't you :-)

Anyway, if files are working I'm ok with it.
