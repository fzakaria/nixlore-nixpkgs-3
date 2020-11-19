From: "sumnerevans" <sumnerevans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] sourcehut: init
Date: Thu, 19 Nov 2020 15:13:07 +0000
Message-ID: <54425.rc526964460@nixpkgs.nixlore.dev>
In-Reply-To: <54425.rc526623623@nixpkgs.nixlore.dev>
References: <54425@nixpkgs.nixlore.dev> <54425.rc526623623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54425#discussion_r526964460
X-GitHub-Login: sumnerevans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/sourcehut/default.nix b/pkgs/applications/version-management/sourcehut/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +# https://github.com/NixOS/nixpkgs/pull/54425#discussion_r250688781
> +
> +let
> +  fetchNodeModules = callPackage ../../networking/instant-messengers/rambox/fetchNodeModules.nix { };
> +
> +  python = python37.override {
> +    packageOverrides = self: super: {
> +      srht = self.callPackage ./core.nix { inherit fetchNodeModules; };

Oh, wow, I feel really dumb now. I missed that `python` was inherited. Thanks for the quick response!
