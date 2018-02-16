From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rust: update jobserver-rs for rust platform builds
Date: Fri, 16 Feb 2018 09:19:02 +0000
Message-ID: <34505.rc168705258@nixpkgs.nixlore.dev>
In-Reply-To: <34505.rc167443124@nixpkgs.nixlore.dev>
References: <34505@nixpkgs.nixlore.dev> <34505.rc167443124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34505#discussion_r168705258
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/default.nix b/pkgs/development/compilers/rust/default.nix
> @@ -7,33 +7,36 @@
> [...]
> +  src = fetchurl {
> +      url = "https://static.rust-lang.org/dist/rustc-${version}-src.tar.gz";
> +      sha256 = "1lrzzp0nh7s61wgfs2h6ilaqi6iq89f1pd1yaf65l87bssyl4ylb";
> +  };
> +  # patches that apply to both cargo and rustc
> +  commonPatches = [
> +    # this patch can be removed when rustc is upgraded to 1.23
> +    ./patches/1.22.1-update-vendored-jobserver.patch

Those are necessary now anyway as we have rustc 1.24 now.
