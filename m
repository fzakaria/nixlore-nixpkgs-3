From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arrayfire: init at 3.6.1
Date: Fri, 07 Sep 2018 08:41:37 +0000
Message-ID: <46133.rc215886983@nixpkgs.nixlore.dev>
In-Reply-To: <46133.rc215528327@nixpkgs.nixlore.dev>
References: <46133@nixpkgs.nixlore.dev> <46133.rc215528327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46133#discussion_r215886983
X-GitHub-Login: srhb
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

I agree that it doesn't look like a trivial build. I'll remark this for review, and maybe someone else can take a look. As far as I can see, the .sh as built doesn't correctly link dependencies anyway, so I don't think this is a functional approach either.
