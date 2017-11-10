From: "P-E-Meunier" <P-E-Meunier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/48] Reintroducing mkRustCrate
Date: Fri, 10 Nov 2017 10:49:24 +0000
Message-ID: <31150.rc150205287@nixpkgs.nixlore.dev>
In-Reply-To: <31150.rc150203086@nixpkgs.nixlore.dev>
References: <31150@nixpkgs.nixlore.dev> <31150.rc150203086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31150#discussion_r150205287
X-GitHub-Login: P-E-Meunier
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

I was, but for some strange reason, `fetchzip` doesn't work in a sandbox here. I believe this is linked with the fact that curl downloads a file called `download`, which needs to be renamed to `something.tar.gz` for fetchzip to guess how to unzip it.

@Mic92 suggested that solution.
