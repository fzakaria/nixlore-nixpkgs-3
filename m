From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] libgit2: 0.25.1 -> 0.26.0
Date: Fri, 03 Nov 2017 22:56:55 +0000
Message-ID: <31119.rc148909500@nixpkgs.nixlore.dev>
In-Reply-To: <31119.patch.ce1b0c05a52f@nixpkgs.nixlore.dev>
References: <31119@nixpkgs.nixlore.dev> <31119.patch.ce1b0c05a52f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31119#discussion_r148909500
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/git2/default.nix b/pkgs/development/libraries/git2/default.nix
> @@ -1,13 +1,16 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "libgit2";
> +    repo = "libgit2";
> +    rev = "v${version}";
> +    inherit sha256;
>    };
>  
>    # TODO: `cargo` (rust's package manager) surfaced a serious bug in

The patch here should no longer necessary since https://github.com/libgit2/libgit2/issues/3885 was fixed in 2.24.4.
