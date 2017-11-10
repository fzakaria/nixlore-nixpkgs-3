From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/48] Reintroducing mkRustCrate
Date: Fri, 10 Nov 2017 10:38:48 +0000
Message-ID: <31150.rc150203086@nixpkgs.nixlore.dev>
In-Reply-To: <31150.patch.6088db3e1c51@nixpkgs.nixlore.dev>
References: <31150@nixpkgs.nixlore.dev> <31150.patch.6088db3e1c51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31150#discussion_r150203086
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/fetchcrate.nix b/pkgs/build-support/rust/fetchcrate.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +  name = "${crateName}-${version}.tar.gz";
> +  url = "https://crates.io/api/v1/crates/${crateName}/${version}/download";
> +  recursiveHash = true;
> +
> +  downloadToTemp = true;
> +
> +  postFetch =

Is there a reason for not using `fetchzip`? On first glance it looks more applicable here.
