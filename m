From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Added fetchRepoProject
Date: Fri, 24 Mar 2017 03:16:38 +0000
Message-ID: <24239.rc107828337@nixpkgs.nixlore.dev>
In-Reply-To: <24239@nixpkgs.nixlore.dev>
References: <24239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24239#discussion_r107828337
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchrepoproject/test.nix b/pkgs/build-support/fetchrepoproject/test.nix
> @@ -0,0 +1,12 @@
> [...]
> +let fetcher = import ./default.nix {inherit stdenv cacert
> +git gitRepo gnupg;};
> +in
> +  fetcher {
> +  name = "foo";
> +  manifest = "https://github.com/CopperheadOS/platform_manifest.git";
> +  rev="nougat-mr1.1-release";
> +  sha256 = "51rhjsqka5v02zw6k0m4fnwz8xrx70ifar4afsndm88i6fbd3vaw"; #fake hash, don't worry

Why would I worry about the hash? 😄
