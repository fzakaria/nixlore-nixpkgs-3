From: "yurrriq" <yurrriq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] conftest: init at 0.7.0
Date: Fri, 21 Jun 2019 21:03:27 +0000
Message-ID: <63610.rc296393756@nixpkgs.nixlore.dev>
In-Reply-To: <63610.rc296345753@nixpkgs.nixlore.dev>
References: <63610@nixpkgs.nixlore.dev> <63610.rc296345753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63610#discussion_r296393756
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/conftest/default.nix b/pkgs/development/tools/conftest/default.nix
> @@ -0,0 +1,34 @@
> +{ lib, buildGoModule, fetchFromGitHub }:
> +
> +let version = "0.7.0"; in
> +
> +buildGoModule {
> +  pname = "helmfile";
> +  inherit version;

I tend to prefer to avoid `rec` when trivial, as it can lead to ambiguity. In this case I don't have strong enough feelings, so I'll take your suggestion.
