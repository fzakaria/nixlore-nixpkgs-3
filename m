From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.dateparser: 0.3.2-pre-2016-01-21 -> 0.6.0
Date: Tue, 12 Dec 2017 11:05:51 +0000
Message-ID: <32591.rc156334673@nixpkgs.nixlore.dev>
In-Reply-To: <32591.patch.ba19c2d18e25@nixpkgs.nixlore.dev>
References: <32591@nixpkgs.nixlore.dev> <32591.patch.ba19c2d18e25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32591#discussion_r156334673
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dateparser/default.nix b/pkgs/development/python-modules/dateparser/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +  src = fetchgit {
> +    url = "https://github.com/scrapinghub/dateparser.git";
> +    rev = "refs/tags/v${version}";
> +    sha256 = "0q2vyzvlj46r6pr0s6m1a0md1cpg9nv1n3xw286l4x2cc7fj2g3y";
> +  };
> +
> +  LC_ALL = "en_US.UTF-8";

likely only needed for tests -> `export` in `preCheck`
