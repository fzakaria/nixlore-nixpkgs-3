From: "spacekitteh" <spacekitteh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fetchRepoProject: fixes; more options
Date: Sun, 26 Mar 2017 23:53:10 +0000
Message-ID: <24347.rc108076117@nixpkgs.nixlore.dev>
In-Reply-To: <24347.rc108064457@nixpkgs.nixlore.dev>
References: <24347@nixpkgs.nixlore.dev> <24347.rc108064457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24347#discussion_r108076117
X-GitHub-Login: spacekitteh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchrepoproject/default.nix b/pkgs/build-support/fetchrepoproject/default.nix
> @@ -1,10 +1,31 @@
> [...]
> +with stdenv.lib;
> +
> +let
> +  repoInitFlags = [
> +    "--manifest-url=${manifest}"
> +    "--manifest-branch=${rev}"
> +    "--depth=1"
> +    #TODO: fetching clone.bundle seems to fail spectacularly inside a sandbox.

The problem is because of https://github.com/NixOS/nixpkgs/issues/24345
