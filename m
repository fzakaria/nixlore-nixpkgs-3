From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sks: init at 1.1.6
Date: Sat, 26 Nov 2016 13:26:53 +0000
Message-ID: <20717.rc89671641@nixpkgs.nixlore.dev>
In-Reply-To: <20717.patch.6c4557424252@nixpkgs.nixlore.dev>
References: <20717@nixpkgs.nixlore.dev> <20717.patch.6c4557424252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20717#discussion_r89671641
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sks/default.nix b/pkgs/servers/sks/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +
> +  doCheck = true;
> +  checkPhase = "./sks unit_test";
> +
> +  postInstall = ''
> +    mkdir --parents $out/var/lib/sks
> +    rm --recursive ./sampleConfig/debian
> +    cp ./sampleConfig/* $out/var/lib/sks

This is not a good patch for sample configs. In var should be variable data like state. This shouldn't typically be in the Nix store.

We don't have a clear convention where to put sample configs but most packages use paths like `$out/etc`, `$out/share` or `$out/share/doc` (last one being from the Debian Policy).
