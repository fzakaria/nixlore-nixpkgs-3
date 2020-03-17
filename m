From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] blender: add OpenImageDenoise support
Date: Tue, 17 Mar 2020 05:23:39 +0000
Message-ID: <82736.rc393450783@nixpkgs.nixlore.dev>
In-Reply-To: <82736.patch.2cc3a34d4a8e@nixpkgs.nixlore.dev>
References: <82736@nixpkgs.nixlore.dev> <82736.patch.2cc3a34d4a8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82736#discussion_r393450783
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openimagedenoise/default.nix b/pkgs/development/libraries/openimagedenoise/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "032s7vablqnmrcc4xf2c94kwj0kbcd64bram10g0yc42fg0a3r9m";
> +    fetchSubmodules = true;
> +  };
> +
> +  nativeBuildInputs = [ cmake tbb git python ];
> +  buildInputs = [];
> +  cmakeFlags = [];

For most parameters of `mkDerivation`, there is no need to set them to empty arrays. Please don't add unneeded lines.
