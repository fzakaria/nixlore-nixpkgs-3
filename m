From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] init bulletml and rrootage
Date: Tue, 08 May 2018 07:35:33 +0000
Message-ID: <35482.rc186640195@nixpkgs.nixlore.dev>
In-Reply-To: <35482.patch.548277d0c7bf@nixpkgs.nixlore.dev>
References: <35482@nixpkgs.nixlore.dev> <35482.patch.548277d0c7bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35482#discussion_r186640195
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/bulletml/default.nix b/pkgs/development/libraries/bulletml/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +    (debianPatch "makefile" "0z6yxanxmarx0s08gh12pk2wfqjk8g797wmfcqczdv1i6xc7nqzp")
> +    (debianPatch "includes" "1n11j5695hs9pspslf748w2cq5d78s6bwhyl476wp6gcq6jw20bw")
> +    (debianPatch "get-rid-of-boost" "1wc8jxlxmdx53mhgx55wzysxxbbrdmq6dpfbb8rrrbkdz5b59hjm")
> +  ];
> +
> +  makeFlags = [
> +    "-C src"
> +    "CC=c++" # Needed for darwin

My bad `CXX=c++` and `CC=cc` hopefully produce better results.
