From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulumi: init at 0.16.2
Date: Tue, 27 Nov 2018 15:39:40 +0000
Message-ID: <49633.rc236719432@nixpkgs.nixlore.dev>
In-Reply-To: <49633.rc236565278@nixpkgs.nixlore.dev>
References: <49633@nixpkgs.nixlore.dev> <49633.rc236565278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49633#discussion_r236719432
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/pulumi/default.nix b/pkgs/tools/admin/pulumi/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  name = "pulumi-${version}";
> +  version = "0.16.2";
> +
> +  pulumiArchPackage = {
> +    "x86_64-linux" = {
> +      url = "https://get.pulumi.com/releases/sdk/pulumi-v${version}-linux-x64.tar.gz";

Can you add the `switch the dropdown to “manual” on https://pulumi.io/quickstart/install.html` comment to the source? Especially as it's unintuitive :)

As for the fact it's not built from source, then `pulumi` should be replaced with `pulumi-bin` in `all-packages.nix`, as the convention appears to be on nixpkgs for packages that are not built from source while they could.
