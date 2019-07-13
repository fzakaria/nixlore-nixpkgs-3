From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] victor-mono: init at 1.2.1
Date: Sat, 13 Jul 2019 09:08:11 +0000
Message-ID: <64694.rc303198066@nixpkgs.nixlore.dev>
In-Reply-To: <64694.patch.5e51a6073e4d@nixpkgs.nixlore.dev>
References: <64694@nixpkgs.nixlore.dev> <64694.patch.5e51a6073e4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64694#discussion_r303198066
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/victor-mono/default.nix b/pkgs/data/fonts/victor-mono/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +  postFetch = ''
> +    tar xf $downloadedFile --strip=1
> +    unzip public/VictorMonoAll.zip TTF/\*
> +    mkdir -p $out/share/fonts/truetype/${pname}
> +    cp TTF/*.ttf $out/share/fonts/truetype/${pname}
> +  '';
> +  sha256 = "0gisjcywmn3kjgwfmzcv8ibxqd126s93id2w0zjly0c7m3ckamh8";

I would also include a newline before this one but this is just nitpicking
