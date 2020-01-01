From: "mehlon" <mehlon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyperrogue: 10.5e -> 11.2d
Date: Wed, 01 Jan 2020 00:04:22 +0000
Message-ID: <76756.rc362293801@nixpkgs.nixlore.dev>
In-Reply-To: <76756.patch.c510bbf0114b@nixpkgs.nixlore.dev>
References: <76756@nixpkgs.nixlore.dev> <76756.patch.c510bbf0114b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76756#discussion_r362293801
X-GitHub-Login: mehlon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/hyperrogue/default.nix b/pkgs/games/hyperrogue/default.nix
> @@ -3,13 +3,13 @@
> [...]
> +  version = "11.2d";
>  
>    src = fetchFromGitHub {
>      owner = "zenorogue";
>      repo = "hyperrogue";
> -    rev = "v${version}";
> -    sha256 = "1sjr26if3xv8xv52app1hkxs0bbgbviagydm4mdwbxjpd6v3d1aa";
> +    rev = stdenv.lib.strings.stringAsChars (x: if x == "." then "" else x) "v${version}";

I added this because the URL previously ended in v10.5e but now ends in v112d so I had to delete the dot.
