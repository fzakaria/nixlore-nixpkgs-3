From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cysignals init
Date: Wed, 11 Apr 2018 21:34:02 +0000
Message-ID: <38781.rc180905289@nixpkgs.nixlore.dev>
In-Reply-To: <38781.patch.1ea9ea36846b@nixpkgs.nixlore.dev>
References: <38781@nixpkgs.nixlore.dev> <38781.patch.1ea9ea36846b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38781#discussion_r180905289
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cysignals/default.nix b/pkgs/development/python-modules/cysignals/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  preCheck = ''
> +    # Make sure cysignals-CSI is in PATH
> +    export PATH="$out/bin:$PATH"
> +  '';
> +
> +  buildInputs = [
> +    cython
> +    sphinx

If sphinx is only used for generating docs, it belongs into `nativeBuildInputs`.
Any reason for not putting `cython` in `propagatedBuildInputs`?
@FRidh What's the normal place for `cython`?
