From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] helix-cli: init at 2018.1.1705517
Date: Sat, 13 Oct 2018 07:02:32 +0000
Message-ID: <48091.rc224951820@nixpkgs.nixlore.dev>
In-Reply-To: <48091.patch.56faea6e2739@nixpkgs.nixlore.dev>
References: <48091@nixpkgs.nixlore.dev> <48091.patch.56faea6e2739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48091#discussion_r224951820
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/helix-cli/default.nix b/pkgs/applications/version-management/helix-cli/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  buildCommand = ''
> +    mkdir -p $out/bin/
> +    cp $src $out/bin/p4
> +    chmod +x $out/bin/p4
> +
> +    chmod +w $out/bin/p4
> +
> +    patchelf --interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \

It would be better to do this at `installPhase` (`chmod +w` would then be useless). Note you can use the attribute `dontBuild` to skip the bulid phase if needed.
Also, `install -D -m755 p4 $out/bin/p4` does a lot of job for you :/
