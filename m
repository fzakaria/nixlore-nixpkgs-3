From: "manveru" <manveru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] htmlbeautifier: init at 1.3.1
Date: Sun, 07 Jun 2020 21:44:08 +0000
Message-ID: <87928.rc436404656@nixpkgs.nixlore.dev>
In-Reply-To: <87928.patch.7e91825e09a0@nixpkgs.nixlore.dev>
References: <87928@nixpkgs.nixlore.dev> <87928.patch.7e91825e09a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87928#discussion_r436404656
X-GitHub-Login: manveru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/htmlbeautifier/default.nix b/pkgs/development/web/htmlbeautifier/default.nix
> @@ -0,0 +1,20 @@
> +{ lib, bundlerApp, bundlerUpdateScript, ruby }:
> +
> +bundlerApp {
> +  inherit ruby;
> +  pname = "htmlbeautifier";
> +  gemfile = ./Gemfile;
> +  lockfile = ./Gemfile.lock;
> +  gemset = ./gemset.nix;

This can be expressed as `gemdir = ./.;`
