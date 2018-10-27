From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpuset: init at 1.5.8
Date: Sat, 27 Oct 2018 19:26:17 +0000
Message-ID: <48765.rc228723768@nixpkgs.nixlore.dev>
In-Reply-To: <48765.rc228717431@nixpkgs.nixlore.dev>
References: <48765@nixpkgs.nixlore.dev> <48765.rc228717431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48765#discussion_r228723768
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/cpuset/default.nix b/pkgs/os-specific/linux/cpuset/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  version = "1.5.8";
> +
> +  propagatedBuildInputs = [ ];
> +
> +  makeFlags = [ "prefix=$(out)" ];
> +
> +  src = fetchgit {
> +    url = "${meta.homepage}.git";

It fetches github's tarballs which is much quicker than cloning the full repository
