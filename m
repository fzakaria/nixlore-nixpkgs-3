From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] tangled-knot, tangled-bobbin: init at 1.21.0, tangled-spindle: init at 1.20.2, nixos/tangled-knot, nixos/tangled-bobbin, nixos/tangled-spindle: init module
Date: Tue, 22 Dec 2026 14:35:48 +0000
Message-ID: <605737.rc5018791692@nixpkgs.nixlore.dev>
In-Reply-To: <605737.rc5018465206@nixpkgs.nixlore.dev>
References: <605737@nixpkgs.nixlore.dev> <605737.rc5018465206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605737#discussion_r5018791692
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222143548.bpEmLJNmmvMq_T7mczU-hJ5VY6gvj8mV5UOXc1_VuKo@z>

> diff --git a/pkgs/by-name/ta/tangled-knot/package.nix b/pkgs/by-name/ta/tangled-knot/package.nix
> @@ -0,0 +1,83 @@
> [...]
> +
> +  # Tests start servers on localhost
> +  __darwinAllowLocalNetworking = true;
> +
> +  passthru = {
> +    tests.nixos = nixosTests.tangled-knot;
> +    updateScript = nix-update-script {
> +      extraArgs = [ "--version-regex=v(\\d+\\.\\d+\\.\\d+)$" ];

Please, _never_ use the "request changes" review type for nits. These are only for issues that are considered blocking. See https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#review-and-merge-conventions
