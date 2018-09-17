From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Non broken fetchcargo
Date: Mon, 17 Sep 2018 18:00:49 +0000
Message-ID: <46362.rc218168666@nixpkgs.nixlore.dev>
In-Reply-To: <46362.patch.50578abfc5e4@nixpkgs.nixlore.dev>
References: <46362@nixpkgs.nixlore.dev> <46362.patch.50578abfc5e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46362#discussion_r218168666
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/fetchcargo.nix b/pkgs/build-support/rust/fetchcargo.nix
> @@ -1,8 +1,24 @@
> [...]
> +  doInstallCheck = true;
> +  installCheckPhase = ''
> +    # check that ./fetchcargo-default-config.toml is a fix point
> +    reference=${./fetchcargo-default-config.toml}
> +    < $reference $out/bin/cargo-vendor-normalise > test;
> +    cmp test $reference
> +  '';
> +  buildInputs = [ (python3.withPackages(ps: [ ps.toml ])) ];

I just realized we cannot use the results `python3.withPackages` to replace the shebang of the shell script on macOS, instead we must call the wrapped python executable and pass `cargo-vendor-normalise.py` as the first argument. 
On macOS shebangs must be binaries and cannot be scripts with shebangs itself.
