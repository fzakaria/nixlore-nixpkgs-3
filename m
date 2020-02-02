From: "happy-river" <happy-river@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] Add Mastodon package and module
Date: Sun, 02 Feb 2020 21:03:13 +0000
Message-ID: <78810.rc373874830@nixpkgs.nixlore.dev>
In-Reply-To: <78810.patch.fe73376fcfe2@nixpkgs.nixlore.dev>
References: <78810@nixpkgs.nixlore.dev> <78810.patch.fe73376fcfe2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78810#discussion_r373874830
X-GitHub-Login: happy-river
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mastodon/source.nix b/pkgs/servers/mastodon/source.nix
> @@ -0,0 +1,14 @@
> +{ fetchgit, runCommand, jq }: let
> +  src = fetchgit {
> +    url = "https://github.com/tootsuite/mastodon.git";
> +    rev = "v3.0.1";
> +    sha256 = "11vljzarhgs6hik6qhimlaimqm5ysljf9jm402r5fpy6axh6yksc";
> +  };
> +  version = import ./version.nix;
> +in runCommand "mastodon-source" { buildInputs = [ jq ]; } ''

Thanks for the suggestions. I reworked it to use `applyPatches`.
