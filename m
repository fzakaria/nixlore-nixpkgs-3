From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lief: init at 0.9.0
Date: Tue, 26 Jun 2018 13:43:46 +0000
Message-ID: <42565.rc198147954@nixpkgs.nixlore.dev>
In-Reply-To: <42565.rc198085892@nixpkgs.nixlore.dev>
References: <42565@nixpkgs.nixlore.dev> <42565.rc198085892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42565#discussion_r198147954
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/lief/default.nix b/pkgs/development/libraries/lief/default.nix
> @@ -0,0 +1,14 @@
> [...]
> +
> +  meta = with stdenv.lib; {
> +    description = "Library to Instrument Executable Formats";
> +    homepage = https://lief.quarkslab.com/;
> +    license = [ licenses.asl20 ];
> +    platforms = platforms.linux;
> +    maintainers = [ maintainers.lassulus ];
> +  };

This use is definitely okay. fetchzip output can be installed as a normal derivation so it is pretty much needed to use meta here. I also much prefer it to the all too common ```cp -r $src/* $out``` because it will be fixed output.
