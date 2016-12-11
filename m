From: "spinus" <spinus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/keystone: init at liberty version
Date: Sun, 11 Dec 2016 01:43:52 +0000
Message-ID: <20905.rc91845969@nixpkgs.nixlore.dev>
In-Reply-To: <20905.patch.54c0bf6d7b7d@nixpkgs.nixlore.dev>
References: <20905@nixpkgs.nixlore.dev> <20905.patch.54c0bf6d7b7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20905#discussion_r91845969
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

if you add 
```
default = "fromFile";
```
I'll be more than happy.
