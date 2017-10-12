From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Rust 1.20.0
Date: Thu, 12 Oct 2017 19:29:43 +0000
Message-ID: <30088.rc144387626@nixpkgs.nixlore.dev>
In-Reply-To: <30088.patch.5f8cf0048ea0@nixpkgs.nixlore.dev>
References: <30088@nixpkgs.nixlore.dev> <30088.patch.5f8cf0048ea0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30088#discussion_r144387626
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6180,33 +6180,9 @@ with pkgs;
> [...]
> -     };
> -  });
> -
> -  cargo = rust.cargo;
> -  rustc = rust.rustc;
> -
> -  cargo-edit = callPackage ../tools/package-management/cargo-edit { };
> +  # For beta and nightly releases use the nixpkgs-mozilla overlay

Can you make this comment into an assertion that triggers upon trying to access the old names? It can be removed after some transition period.
