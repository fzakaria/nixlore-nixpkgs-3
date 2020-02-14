From: "Shados" <Shados@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luajit: Expose build options, enable JIT debug module
Date: Fri, 14 Feb 2020 02:10:09 +0000
Message-ID: <79194.rc379219415@nixpkgs.nixlore.dev>
In-Reply-To: <79194.rc378941174@nixpkgs.nixlore.dev>
References: <79194@nixpkgs.nixlore.dev> <79194.rc378941174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79194#discussion_r379219415
X-GitHub-Login: Shados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/luajit/default.nix b/pkgs/development/interpreters/luajit/default.nix
> @@ -22,27 +44,34 @@ stdenv.mkDerivation rec {
> [...]
> +      substituteInPlace src/Makefile --replace "#CCDEBUG= -g" "CCDEBUG= -g"
> +    fi
>    '';
>  
>    configurePhase = false;
>  
> +  buildFlags = [
> +    "amalg" # Build highly optimized version

To my knowledge, the only downside is that the *build* process with `amalg` enabled consumes more memory. `amalg` is the recommended target for binary distribution.
