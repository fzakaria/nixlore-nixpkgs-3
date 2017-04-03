From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nomacs: init at 3.4
Date: Mon, 03 Apr 2017 07:41:09 +0000
Message-ID: <24580.rc109355191@nixpkgs.nixlore.dev>
In-Reply-To: <24580.patch.248b302a61ca@nixpkgs.nixlore.dev>
References: <24580@nixpkgs.nixlore.dev> <24580.patch.248b302a61ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24580#discussion_r109355191
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/nomacs/default.nix b/pkgs/applications/graphics/nomacs/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +, libtiff
> +, quazip
> +}:
> +
> +stdenv.mkDerivation rec {
> +  version = "3.4";
> +  src = fetchurl {
> +    url = "https://github.com/nomacs/nomacs/archive/${version}.tar.gz";

We prefer `fetchFromGitHub` usually here.
