From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker-slim: init at 1.26.1
Date: Sat, 14 Dec 2019 15:56:39 +0000
Message-ID: <75564.rc357924835@nixpkgs.nixlore.dev>
In-Reply-To: <75564.rc357434023@nixpkgs.nixlore.dev>
References: <75564@nixpkgs.nixlore.dev> <75564.rc357434023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75564#discussion_r357924835
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/docker-slim/default.nix b/pkgs/tools/misc/docker-slim/default.nix
> @@ -0,0 +1,29 @@
> +{ buildGoModule, fetchFromGitHub, stdenv, docker }:
> +
> +buildGoModule rec {

> Sure, thanks. Can you please tell me how to recognize that myself so I can be better in the future?


If upstream has its dependencies in a `vendor/` directory, it's fine to use `buildGoPackage`, if `go.mod` is used, `buildGoModule` can be used :)
