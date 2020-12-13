From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sources: Add explicitSource
Date: Sun, 13 Dec 2020 22:27:20 +0000
Message-ID: <56985.rc542019978@nixpkgs.nixlore.dev>
In-Reply-To: <56985.rc263137208@nixpkgs.nixlore.dev>
References: <56985@nixpkgs.nixlore.dev> <56985.rc263137208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56985#discussion_r542019978
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/sources.nix b/lib/sources.nix
> @@ -101,4 +101,201 @@ rec {
> [...]
> +  #
> +  # But consider that in most cases you will not want to include files
> +  # that are not relevant for the build, such as `.nix` files, so that
> +  # input hashes do not change unnecessarily.
> +  #
> +  # If you want to combine it with other filters, use `explicitSourceFilter`
> +  # directly instead.
> +  explicitFilterSource = name: topPath: filterArgs:

I tried to somehow blend in with exisitng name conventions in the file, but it's difficult because they are different, e.g.:

* `cleanSource` implemented by `cleanSourceFilter`
* `filterSource` (a `builtin`)

Maybe the best is to make it

* `explicitSource` implemented by `explicitSourceFilter`

I've made that change.
