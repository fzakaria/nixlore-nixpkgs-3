From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rubiks: init at 20070917
Date: Sat, 14 Apr 2018 08:31:25 +0000
Message-ID: <38803.rc181545949@nixpkgs.nixlore.dev>
In-Reply-To: <38803.rc181545602@nixpkgs.nixlore.dev>
References: <38803@nixpkgs.nixlore.dev> <38803.rc181545602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38803#discussion_r181545949
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/rubiks/default.nix b/pkgs/development/libraries/science/math/rubiks/default.nix
> @@ -0,0 +1,83 @@
> [...]
> +  '';
> +
> +  # everything is done in `make install`
> +  buildPhase = "true";
> +
> +  installFlags = [
> +    "DESTDIR=${placeholder "out"}"
> +    "PREFIX="

No, it's `--prefix` that is set by default: https://nixos.org/nixpkgs/manual/#ssec-configure-phase

Does it work if you do just `"PREFIX=$out"`?
