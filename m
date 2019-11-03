From: "evanjs" <evanjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-geiger: init at 0.7.3
Date: Sun, 03 Nov 2019 20:26:07 +0000
Message-ID: <72633.rc341870653@nixpkgs.nixlore.dev>
In-Reply-To: <72633.rc341829855@nixpkgs.nixlore.dev>
References: <72633@nixpkgs.nixlore.dev> <72633.rc341829855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72633#discussion_r341870653
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-geiger/default.nix b/pkgs/development/tools/rust/cargo-geiger/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "anderejd";
> +    repo = pname;
> +    rev = "${pname}-${version}";
> +    sha256 = "1lm8dx19svdpg99zbpfcm1272n18y63sq756hf6k99zi51av17xc";
> +  };
> +
> +  doCheck = false;

In the case that doesn't work, then yes, [skipping specific tests](https://github.com/NixOS/nixpkgs/blob/63746f6bcf62648445674108c828e7e0c47d8c99/pkgs/development/tools/rust/racer/default.nix#L29) seems pretty straight-forward to me.
