From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/keystone: init at liberty version
Date: Sun, 11 Dec 2016 07:37:29 +0000
Message-ID: <20905.rc91850019@nixpkgs.nixlore.dev>
In-Reply-To: <20905.rc91845969@nixpkgs.nixlore.dev>
References: <20905@nixpkgs.nixlore.dev> <20905.rc91845969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20905#discussion_r91850019
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/openstack/common.nix b/nixos/modules/virtualisation/openstack/common.nix
> @@ -0,0 +1,49 @@
> [...]
> +      type = types.submodule ({
> +        options = {
> +          pattern = mkOption {
> +            type = types.str;
> +            default = "##${name}##";
> +            description = "The pattern that represent the secret.";
> +            };
> +          storage = mkOption {

I guess this is not working. If you set this default, I guess you can not use fromNixStore anymore.
But anyway, the user have to declare these variable, and I think the name is enough explicit to inform the user its password will be store in the nix store or not.
