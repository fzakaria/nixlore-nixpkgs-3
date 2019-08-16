From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tusk: init at v0.23.0
Date: Fri, 16 Aug 2019 11:48:10 +0000
Message-ID: <66710.rc314687556@nixpkgs.nixlore.dev>
In-Reply-To: <66710.patch.0dd8ee7d0cba@nixpkgs.nixlore.dev>
References: <66710@nixpkgs.nixlore.dev> <66710.patch.0dd8ee7d0cba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66710#discussion_r314687556
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/tusk/default.nix b/pkgs/applications/office/tusk/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +let
> +  pname = "tusk";
> +  version = "v0.23.0";
> +in appimageTools.wrapType2 rec {
> +  name = "${pname}-${version}";
> +  src = fetchurl {
> +    url = "https://github.com/klaussinani/tusk/releases/download/v0.23.0/tusk-0.23.0-x86_64.AppImage";

Please take advantage of pname and version variables.
