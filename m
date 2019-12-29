From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] certbot: 0.39.0 -> 1.0.0
Date: Sun, 29 Dec 2019 18:39:51 +0000
Message-ID: <75663.rc361865930@nixpkgs.nixlore.dev>
In-Reply-To: <75663.rc361823663@nixpkgs.nixlore.dev>
References: <75663@nixpkgs.nixlore.dev> <75663.rc361823663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75663#discussion_r361865930
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/certbot/default.nix b/pkgs/tools/admin/certbot/default.nix
> @@ -55,15 +53,7 @@ python37Packages.buildPythonApplication rec {
> [...]
> -  doCheck = false;
> -
> -  checkPhase = ''
> -    PATH="$out/bin:${nginx}/bin:$PATH" pytest certbot-ci/certbot_integration_tests
> -  '';
> -
> -  dontUseSetuptoolsCheck = true;
> +  doCheck = true;

Yes, I'm also feeling much more confident with tests being enabled.
