From: "jmagoon" <jmagoon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arrayfire: init at 3.6.1
Date: Thu, 06 Sep 2018 16:29:36 +0000
Message-ID: <46133.rc215693222@nixpkgs.nixlore.dev>
In-Reply-To: <46133.rc215528327@nixpkgs.nixlore.dev>
References: <46133@nixpkgs.nixlore.dev> <46133.rc215528327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46133#discussion_r215693222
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

I can give it another attempt though. It's possible I messed something up with runtime dependencies for the library.
