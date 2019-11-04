From: "evanjs" <evanjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-geiger: init at 0.7.3
Date: Mon, 04 Nov 2019 00:17:21 +0000
Message-ID: <72633.rc341882558@nixpkgs.nixlore.dev>
In-Reply-To: <72633.rc341829855@nixpkgs.nixlore.dev>
References: <72633@nixpkgs.nixlore.dev> <72633.rc341829855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72633#discussion_r341882558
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

Decided to settle on disabling a few tests for now.
I was able to compile after skipping 3 out of 7 tests.

I also added a note on how we might be able to run these in the future.
