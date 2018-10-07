From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] howl: init at 0.5.3
Date: Sun, 07 Oct 2018 20:29:48 +0000
Message-ID: <47979.rc223226693@nixpkgs.nixlore.dev>
In-Reply-To: <47979.rc223193524@nixpkgs.nixlore.dev>
References: <47979@nixpkgs.nixlore.dev> <47979.rc223193524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47979#discussion_r223226693
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/howl/default.nix b/pkgs/applications/editors/howl/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +with stdenv.lib;
> +
> +stdenv.mkDerivation rec {
> +  name = "howl-${version}";
> +  version = "0.5.3";
> +
> +  src = fetchurl {

I see. Please also add a comment explaining that to the `fetchurl`, then this should be good to go.
