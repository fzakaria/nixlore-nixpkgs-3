From: "FlorianFranzen" <FlorianFranzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.joblib: 0.12.4 -> 0.13.2
Date: Sun, 10 Mar 2019 16:12:17 +0000
Message-ID: <57176.rc264046368@nixpkgs.nixlore.dev>
In-Reply-To: <57176.rc264035874@nixpkgs.nixlore.dev>
References: <57176@nixpkgs.nixlore.dev> <57176.rc264035874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57176#discussion_r264046368
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/joblib/default.nix b/pkgs/development/python-modules/joblib/default.nix
> @@ -10,21 +10,27 @@
> [...]
>      rev = version;
> -    sha256 = "06zszgp7wpa4jr554wkk6kkigp4k9n5ad5h08i6w9qih963rlimb";
> +    sha256 = "11bspmm2is8akcld2kh6bgp0in1ggdy91qsk5zqybzgapc8b4zdf";
>    };
>  
> +  # python-lz4 compatibility
> +  # https://github.com/joblib/joblib/pull/847
> +  patches = [ ./lz4_version.patch ];

Ok, fixed that. However, now building will fail if the pull request ever changes.
