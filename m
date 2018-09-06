From: "jmagoon" <jmagoon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arrayfire: init at 3.6.1
Date: Thu, 06 Sep 2018 16:22:13 +0000
Message-ID: <46133.rc215690672@nixpkgs.nixlore.dev>
In-Reply-To: <46133.rc215528327@nixpkgs.nixlore.dev>
References: <46133@nixpkgs.nixlore.dev> <46133.rc215528327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46133#discussion_r215690672
X-GitHub-Login: jmagoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/arrayfire/default.nix b/pkgs/development/libraries/arrayfire/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    url = "http://arrayfire.s3.amazonaws.com/3.6.1/ArrayFire-v3.6.1_Linux_x86_64.sh";
> +    sha256 = "14qsdbq2yz5bmj5zg4y8sb9pybz2h41zsc3fqv9nhmfmllb004gc";
> +  };
> +
> +  phases = "installPhase";
> +
> +  installPhase = ''
> +    bash ${src} --include-subdirs --prefix=$out

When building from source I was unable to get certain dependencies to work, especially with OpenCL and CUDA (I don't have a nvidia card, but the source build requires all of the dependencies). These prebuilt libs worked right out of the box. Is there a reason the source build is preferred? If so I can remove this PR, as I was unable to get the source version to build on NixOS. It also checks out a series of git submodules and such, so takes about 1-2 hours to build from source.
