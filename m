From: "cust0dian-old" <cust0dian-old@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nushell: 0.8.0 -> 0.9.0
Date: Thu, 30 Jan 2020 11:22:52 +0000
Message-ID: <78782.rc372894049@nixpkgs.nixlore.dev>
In-Reply-To: <78782.patch.e8e47ce9455e@nixpkgs.nixlore.dev>
References: <78782@nixpkgs.nixlore.dev> <78782.patch.e8e47ce9455e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78782#discussion_r372894049
X-GitHub-Login: cust0dian-old
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/nushell/default.nix b/pkgs/shells/nushell/default.nix
> @@ -9,36 +10,46 @@
> [...]
> +  cargoTestFlags = lib.optional withTestBinaries "--features test-bins";
>  
>    preCheck = ''
>      export HOME=$TMPDIR
>    '';
>  
> -  meta = with stdenv.lib; {
> +  checkPhase = ''

Currently there doesn't seem to be a way to pass options to [`cargo test` itself](https://github.com/NixOS/nixpkgs/blob/690dd986b2349d2c9cd6437e820954ed400f37f7/pkgs/build-support/rust/default.nix#L151), only to the tested binary via `checkFlags`.

I've introduced a `checkPhase` override here since it's less invasive change, but maybe `buildRustPackage` should allow passing those options instead?

cc @andir (sorry for the ping, but you are listed as a codeowner there so I wanted to get it on your radar)
