From: "Br1ght0ne" <Br1ght0ne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] just: 0.4.5 -> 0.5.10
Date: Thu, 09 Apr 2020 10:11:11 +0000
Message-ID: <84770.rc406100554@nixpkgs.nixlore.dev>
In-Reply-To: <84770.patch.39ac8da86745@nixpkgs.nixlore.dev>
References: <84770@nixpkgs.nixlore.dev> <84770.patch.39ac8da86745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84770#discussion_r406100554
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/just/default.nix b/pkgs/development/tools/just/default.nix
> @@ -20,22 +20,50 @@ rustPlatform.buildRustPackage rec {
>      export USER=just-user
>      export USERNAME=just-user
>  
> -    sed -i tests/integration.rs \
> +    sed -i tests/*.rs \

```suggestion
    sed -i src/justfile.rs tests/*.rs \
```

Then the `sed -i src/justfile.rs` block can be removed.
