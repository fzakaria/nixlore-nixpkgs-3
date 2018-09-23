From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bluez-alsa: init at 1.3.1
Date: Sun, 23 Sep 2018 19:14:52 +0000
Message-ID: <47236.rc219708471@nixpkgs.nixlore.dev>
In-Reply-To: <47236.patch.02bf602819f2@nixpkgs.nixlore.dev>
References: <47236@nixpkgs.nixlore.dev> <47236.patch.02bf602819f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47236#discussion_r219708471
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/bluetooth/bluez-alsa/default.nix b/pkgs/tools/bluetooth/bluez-alsa/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +stdenv.mkDerivation rec {
> +  name = "bluez-alsa-${version}";
> +  version = "1.3.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "Arkq";
> +    repo = "bluez-alsa";
> +    rev = "ddbd2a23a1b9c694b233dc7801cdd17e81b60851";

Why not use `"v${version}"`?
