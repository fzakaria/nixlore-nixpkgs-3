From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/48] Reintroducing mkRustCrate
Date: Tue, 05 Dec 2017 01:38:15 +0000
Message-ID: <31150.rc154826260@nixpkgs.nixlore.dev>
In-Reply-To: <31150.rc153774841@nixpkgs.nixlore.dev>
References: <31150@nixpkgs.nixlore.dev> <31150.rc153774841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31150#discussion_r154826260
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/rust-utils.nix b/pkgs/build-support/rust/rust-utils.nix
> @@ -0,0 +1,374 @@
> [...]
> +             dest=target/buildDeps
> +           fi
> +	fi
> +        ln -s -f $i/lib/*.rlib $dest #*/
> +        ln -s -f $i/lib/*.so $i/lib/*.dylib $dest #*/
> +        if [ -e "$i/lib/link" ]; then
> +            cat $i/lib/link >> target/link
> +            cat $i/lib/link >> target/link.final

Perhaps this would be a good use case for `dev` outputs? I'm not sure.
