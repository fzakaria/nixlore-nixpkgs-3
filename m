From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] {caddy2,h2o}: use hash of path as ETag in Nix store
Date: Sun, 29 Mar 2020 22:34:05 +0000
Message-ID: <83111.rc399863837@nixpkgs.nixlore.dev>
In-Reply-To: <83111.rc399857552@nixpkgs.nixlore.dev>
References: <83111@nixpkgs.nixlore.dev> <83111.rc399857552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83111#discussion_r399863837
X-GitHub-Login: emilazy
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

Okay, made them local for now.
