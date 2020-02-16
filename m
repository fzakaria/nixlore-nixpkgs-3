From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform.fetchCargo: handle custom Cargo.lock patchfiles with validation
Date: Sun, 16 Feb 2020 10:11:45 +0000
Message-ID: <80262.rc379891342@nixpkgs.nixlore.dev>
In-Reply-To: <80262.patch.89a630e08fe2@nixpkgs.nixlore.dev>
References: <80262@nixpkgs.nixlore.dev> <80262.patch.89a630e08fe2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80262#discussion_r379891342
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/railcar/default.nix b/pkgs/applications/virtualization/railcar/default.nix
> @@ -11,15 +11,11 @@ rustPlatform.buildRustPackage rec {
> [...]
> -
> -  cargoSha256 = "1k4y37x783fsd8li17k56vlx5ziwmrz167a0w5mcb9sgyd2kc19a";
> -
> -  buildInputs = [ libseccomp ];
> -
>    # Submitted upstream https://github.com/oracle/railcar/pull/44
>    cargoPatches = [ ./cargo-lock.patch ];
> +  cargoSha256 = "10qxkxpdprl2rcgy52s3q5gyg3i75qmx68rpl7cx1bgjzppfn9c3";

This one was upstreamed months ago, but it looks like Oracle has killed the Railcar project, so I suppose we'll carry this patch around for as long as we keep it packaged.
