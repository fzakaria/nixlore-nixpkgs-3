From: "spacekitteh" <spacekitteh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Added fetchRepoProject
Date: Fri, 24 Mar 2017 03:21:35 +0000
Message-ID: <24239.rc107828705@nixpkgs.nixlore.dev>
In-Reply-To: <24239.rc107828337@nixpkgs.nixlore.dev>
References: <24239@nixpkgs.nixlore.dev> <24239.rc107828337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24239#discussion_r107828705
X-GitHub-Login: spacekitteh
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

the hash is just a random hash to test that repo actually does its thing (that manifest branch, without a tag, follows HEAD)... also it fetches about 80GB of sources |-)

I could change it to a smaller project with a fixed rev, though?
