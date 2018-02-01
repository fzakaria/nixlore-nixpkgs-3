From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] charliecloud: init at 0.2.2
Date: Thu, 01 Feb 2018 20:51:41 +0000
Message-ID: <34484.rc165483765@nixpkgs.nixlore.dev>
In-Reply-To: <34484.patch.32d644bd9d37@nixpkgs.nixlore.dev>
References: <34484@nixpkgs.nixlore.dev> <34484.patch.32d644bd9d37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34484#discussion_r165483765
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/charliecloud/default.nix b/pkgs/applications/virtualization/charliecloud/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +         url = "https://github.com/sstephenson/bats/archive/v${bats_version}.tar.gz";
> +         sha256 = "1myqq56kzwqc7p3inxiv2wgc06kfy3rjf980s5wfw7k8y5j8s3a8";
> +       })
> +    ];
> +
> +  patches = [ ./CONDUCT.md_not_present_into_bats_release.patch ];
> +
> +  buildInputs = [ bash python ];

I guess `bash` is provided by stdenv so, it is not necessary to include it.
