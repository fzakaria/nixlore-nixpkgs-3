From: "esteve" <esteve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tangled-knot: init at 1.20.2
Date: Mon, 21 Dec 2026 20:34:22 +0000
Message-ID: <604695.rc5007592306@nixpkgs.nixlore.dev>
In-Reply-To: <604695.rc4988853937@nixpkgs.nixlore.dev>
References: <604695@nixpkgs.nixlore.dev> <604695.rc4988853937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604695#discussion_r5007592306
X-GitHub-Login: esteve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221203422.RygDiZAtpw-JhyovzM3Mc7UHxfaYw9ix4-XTN87Zz14@z>

> diff --git a/pkgs/by-name/ta/tangled-knot/package.nix b/pkgs/by-name/ta/tangled-knot/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +    rust-jemalloc-sys
> +  ];
> +
> +  checkInputs = [
> +    sqlite
> +  ];
> +
> +  doCheck = false; # currently hits rustc recursion limits

Requiring Rust 1.100 as I did for [tangled-cli](https://github.com/NixOS/nixpkgs/pull/604155/changes#diff-6241689f8c227914c86d91257966de34eebedf7ea4684011935b89d98c4acbfcR15-R16) could perhaps fix this.
