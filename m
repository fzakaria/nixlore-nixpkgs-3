From: "evanjs" <evanjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-geiger: init at 0.7.3
Date: Sun, 03 Nov 2019 18:52:57 +0000
Message-ID: <72633.rc341866268@nixpkgs.nixlore.dev>
In-Reply-To: <72633.rc341829855@nixpkgs.nixlore.dev>
References: <72633@nixpkgs.nixlore.dev> <72633.rc341829855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72633#discussion_r341866268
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

Eh I’d rather not selectively disable tests, but I do want to look at [cargo insta](https://docs.rs/insta/0.12.0/insta/) which this crate seems to use. 

Going to see if there’s anything I can do in `preCheck` or etc.
