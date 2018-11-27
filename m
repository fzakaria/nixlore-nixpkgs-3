From: "peterromfeldhk" <peterromfeldhk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulumi: init at 0.16.2
Date: Tue, 27 Nov 2018 16:47:53 +0000
Message-ID: <49633.rc236751938@nixpkgs.nixlore.dev>
In-Reply-To: <49633.rc236565278@nixpkgs.nixlore.dev>
References: <49633@nixpkgs.nixlore.dev> <49633.rc236565278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49633#discussion_r236751938
X-GitHub-Login: peterromfeldhk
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

i see, ill soon get back to it in more detail when sanitizing our k8s config (hope this one will do it)... wanna add update script and also need providers, was thinking to do it similar to terraform once i got time
