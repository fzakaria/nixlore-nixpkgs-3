From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] galario: init at 1.2.1
Date: Thu, 27 Jun 2019 18:55:31 +0000
Message-ID: <63853.rc298322505@nixpkgs.nixlore.dev>
In-Reply-To: <63853@nixpkgs.nixlore.dev>
References: <63853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63853#discussion_r298322505
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/astronomy/galario/default.nix b/pkgs/applications/science/astronomy/galario/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation rec {
> +  name = "galario-${version}";
> +  version = "1.2.1";
> +
> +  srcs = [
> +    (fetchurl {

You can use `fetchFromGitHub` then you don't need to build the URl yourself.
