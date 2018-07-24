From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] cplex: init at 12.8
Date: Tue, 24 Jul 2018 22:01:29 +0000
Message-ID: <44029.rc204925905@nixpkgs.nixlore.dev>
In-Reply-To: <44029.patch.7aa1e37b2e64@nixpkgs.nixlore.dev>
References: <44029@nixpkgs.nixlore.dev> <44029.patch.7aa1e37b2e64@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44029#discussion_r204925905
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/cplex/default.nix b/pkgs/applications/science/math/cplex/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  name = "cplex-${version}";
> +  version = "128";
> +  installer = "cplex_studio${version}.linux-x86-64.bin";
> +  
> +  src = requireFile rec {
> +    name = "${installer}";

You can just assign `name = "cplex_studio${version}.linux-x86-64.bin";` directly here. And there's no need to use the `$installer` variable down below I'd think
