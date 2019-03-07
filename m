From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-providers: introduce mkTerraformProvider
Date: Thu, 07 Mar 2019 15:57:34 +0000
Message-ID: <57026.rc263447394@nixpkgs.nixlore.dev>
In-Reply-To: <57026.patch.61b09910f5cc@nixpkgs.nixlore.dev>
References: <57026@nixpkgs.nixlore.dev> <57026.patch.61b09910f5cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57026#discussion_r263447394
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/terraform-providers/generic.nix b/pkgs/applications/networking/cluster/terraform-providers/generic.nix
> @@ -0,0 +1,13 @@
> +{ buildGoPackage, src }:
> +# A specialized buildGoPackage for the terraform provider plugins
> +{ pname, version, ... }@attrs:
> +buildGoPackage ({
> +  name = "${pname}-${version}";

what if you pass in `name` instead of `pname` and then access the inner name via `attrs.name`? You'll have to remove the `name` from attrs before you merge them back into this set.

```nix
{ name, version, ... }@attrs:
buildGoPackage ({
  name = "${attrs.name}-${version}"
```
