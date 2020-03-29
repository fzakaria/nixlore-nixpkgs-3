From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] {caddy2,h2o}: use hash of path as ETag in Nix store
Date: Sun, 29 Mar 2020 21:38:47 +0000
Message-ID: <83111.rc399857552@nixpkgs.nixlore.dev>
In-Reply-To: <83111@nixpkgs.nixlore.dev>
References: <83111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83111#discussion_r399857552
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/trivial.nix b/lib/trivial.nix
> @@ -332,4 +332,34 @@ rec {
> [...]
> +  fakeStoreHash = builtins.head
> +    (builtins.split "-" (baseNameOf fakeStorePath));
> +
> +  /* The length of hashes in store paths.
> +
> +     Currently 32, but you never know!
> +  */
> +  storeHashLength = builtins.stringLength fakeStoreHash;

The definitions for `fakeDerivation`, `fakeStorePath` and `fakeStoreHash` are only used by this definition here, and are arguably not of much use for other parts of the code base. So I suggest to just defined them as a `let in` under `storeHashLength`.
