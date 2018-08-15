From: "mpickering" <mpickering@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] slack-cli: init at 0.18.0
Date: Wed, 15 Aug 2018 09:23:31 +0000
Message-ID: <45055.rc210214897@nixpkgs.nixlore.dev>
In-Reply-To: <45055.patch.0e374a1b9c27@nixpkgs.nixlore.dev>
References: <45055@nixpkgs.nixlore.dev> <45055.patch.0e374a1b9c27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45055#discussion_r210214897
X-GitHub-Login: mpickering
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/slack-cli/default.nix b/pkgs/tools/networking/slack-cli/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +{ stdenv, lib, fetchurl, makeWrapper, curl, jq }:
> +
> +stdenv.mkDerivation rec {
> +  name = "slack-cli";
> +  version = "0.18.0";
> +
> +  src = fetchurl {
> +    url = "https://github.com/rockymadden/slack-cli/archive/v${version}.tar.gz";

Using `fetchFromGitHub` is preferred I think.
