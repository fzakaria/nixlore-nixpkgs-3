From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meme: init at 2017-09-10
Date: Fri, 26 Jan 2018 22:21:28 +0000
Message-ID: <34299.rc164236449@nixpkgs.nixlore.dev>
In-Reply-To: <34299.rc164209757@nixpkgs.nixlore.dev>
References: <34299@nixpkgs.nixlore.dev> <34299.rc164209757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34299#discussion_r164236449
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/meme/default.nix b/pkgs/applications/graphics/meme/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  };
> +
> +  meta = with stdenv.lib; {
> +    description = "A command line utility for creating image macro style memes";
> +    homepage = "https://github.com/nomad-software/meme";
> +    license = licenses.mit;
> +    maintainers = [ maintainers.fgaz ];
> +    platforms = platforms.linux;

I... can't figure out how to do it. `with platforms; [ linux darwin ]` doesn't work. `[ "x86_64-linux" "x86_64-darwin" "aarch64-linux" ]` does, but strings are bad, right?

edit: found it. `linux` and `darwin` are lists of platforms, not platforms. So `linux ++ darwin` works.i miss static types
