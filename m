From: "spinus" <spinus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/keystone: init at liberty version
Date: Sun, 11 Dec 2016 11:11:54 +0000
Message-ID: <20905.rc91853558@nixpkgs.nixlore.dev>
In-Reply-To: <20905.rc91845969@nixpkgs.nixlore.dev>
References: <20905@nixpkgs.nixlore.dev> <20905.rc91845969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20905#discussion_r91853558
X-GitHub-Login: spinus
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

If you set default, yes, you can use other values as well. Just without explicit set, the default is taken, that's it.
If you think that explicit decision here is better, fair enough.
