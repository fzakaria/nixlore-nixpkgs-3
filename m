From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gotify-client: init at 2.1.1
Date: Sat, 28 Sep 2019 21:00:08 +0000
Message-ID: <69869.rc329326912@nixpkgs.nixlore.dev>
In-Reply-To: <69869.rc329325947@nixpkgs.nixlore.dev>
References: <69869@nixpkgs.nixlore.dev> <69869.rc329325947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69869#discussion_r329326912
X-GitHub-Login: doronbehar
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

That doesn't fit here IMO because it won't give any benefit - no other variables will be using it.
