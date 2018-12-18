From: "Scriptkiddi" <Scriptkiddi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Gif for cli
Date: Tue, 18 Dec 2018 02:09:54 +0000
Message-ID: <52201.rc242386097@nixpkgs.nixlore.dev>
In-Reply-To: <52201.rc242096873@nixpkgs.nixlore.dev>
References: <52201@nixpkgs.nixlore.dev> <52201.rc242096873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52201#discussion_r242386097
X-GitHub-Login: Scriptkiddi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/gif-for-cli/default.nix b/pkgs/tools/misc/gif-for-cli/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  };
> +
> +  checkInputs = [ python3Packages.coverage ];
> +  buildInputs = [ ffmpeg zlib libjpeg ];
> +  propagatedBuildInputs = [ python3Packages.pillow python3Packages.requests python3Packages.x256 ];
> +
> +  meta = with stdenv.lib; {
> +    description = "Render gifs as ASCII art in your cli.";

fixed, how about longDescriptions, I would expect that it can contain dots is that correct?
