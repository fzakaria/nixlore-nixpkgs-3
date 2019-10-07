From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] criterion: init at version 2.3.3
Date: Mon, 07 Oct 2019 13:00:50 +0000
Message-ID: <70609.rc332004054@nixpkgs.nixlore.dev>
In-Reply-To: <70609.patch.5c35ad24ff46@nixpkgs.nixlore.dev>
References: <70609@nixpkgs.nixlore.dev> <70609.patch.5c35ad24ff46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70609#discussion_r332004054
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/boxfort/default.nix b/pkgs/development/libraries/boxfort/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  src = fetchFromGitHub
> +    { owner = "Snaipe";
> +      repo  = "BoxFort";
> +      rev   = "38fe63046fbabcae34ebc2ee9867d990ac28c4c5";
> +      sha256 = "03zy982d1frpk9fr4hbp1ql1ah06s0v6dy7a56d1zl3jjjljhrhn";
> +    };
> +
> +  buildInputs =

`meson`, `ninja`, `cmake`, `pkg-config`, and potentially `git` should be in `nativeBuildInputs` instead of `buildInputs`.
