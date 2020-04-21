From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add openttd `nml` and `grfcodec` tools
Date: Tue, 21 Apr 2020 19:23:36 +0000
Message-ID: <85698.rc412429134@nixpkgs.nixlore.dev>
In-Reply-To: <85698.patch.82c4085089b1@nixpkgs.nixlore.dev>
References: <85698@nixpkgs.nixlore.dev> <85698.patch.82c4085089b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85698#discussion_r412429134
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/openttd/nml.nix b/pkgs/games/openttd/nml.nix
> @@ -0,0 +1,25 @@
> [...]
> +    sed -E -i 's,Image.VERSION,Image.PILLOW_VERSION,g' nml/version_info.py
> +  '';
> +
> +  propagatedBuildInputs = with python3Packages; [ply pillow];
> +
> +  meta = with stdenv.lib; {
> +    description = "Compiler for OpenTTD NML files";
> +    homepage    = http://openttdcoop.org/;

use quotes for URLs (RFC45)
