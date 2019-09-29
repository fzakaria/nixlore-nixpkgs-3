From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gotify-client: init at 2.1.1
Date: Sun, 29 Sep 2019 10:06:55 +0000
Message-ID: <69869.rc329347327@nixpkgs.nixlore.dev>
In-Reply-To: <69869.rc329325947@nixpkgs.nixlore.dev>
References: <69869@nixpkgs.nixlore.dev> <69869.rc329325947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69869#discussion_r329347327
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/gotify-client/default.nix b/pkgs/applications/networking/gotify-client/default.nix
> @@ -0,0 +1,34 @@
> +{ stdenv, buildGoModule, fetchFromGitHub }:
> +
> +buildGoModule rec {
> +  version = "2.1.1";
> +  name = "gotify-client-${version}";

Most of the bots and scripts are using ```pname``` variable. It's considered a standard practice and lot of effort has been put into migrating other packages over to pname structure.
