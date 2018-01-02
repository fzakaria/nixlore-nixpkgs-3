From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] color_coded: init at 2017-10-30
Date: Tue, 02 Jan 2018 20:03:50 +0000
Message-ID: <33060.rc159304336@nixpkgs.nixlore.dev>
In-Reply-To: <33060.patch.2819db452f93@nixpkgs.nixlore.dev>
References: <33060@nixpkgs.nixlore.dev> <33060.patch.2819db452f93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33060#discussion_r159304336
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/default.nix b/pkgs/misc/vim-plugins/default.nix
> @@ -941,6 +942,35 @@ rec {
> [...]
> +    src = fetchgit {
> +      url = "https://github.com/jeaye/color_coded";
> +      rev = "b450a19bdaaced760ad4c78558043d77bf3ed902";
> +      sha256 = "1sq68c2hx4q95ibdxkywbdksc6lcmmb206acy0704957m8sc8n1f";
> +    };
> +    dependencies = [];
> +    buildInputs = [
> +      stdenv

you don't need to add stdenv here, also nativeBuildInputs is more correct for cmake.
