From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] cling: init at 0.7.0
Date: Thu, 19 Nov 2020 18:04:44 +0000
Message-ID: <64319.rc527092001@nixpkgs.nixlore.dev>
In-Reply-To: <64319.rc526360719@nixpkgs.nixlore.dev>
References: <64319@nixpkgs.nixlore.dev> <64319.rc526360719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64319#discussion_r527092001
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/cling/default.nix b/pkgs/development/interpreters/cling/default.nix
> @@ -0,0 +1,93 @@
> [...]
> +  # libclingJupyter.so, so the makeWrapper approach to wrapping the binary doesn't work.
> +  # Thus, if you're packaging a Jupyter kernel, you either need to pass these flags as extra
> +  # args to xcpp (for xeus-cling) or put them in the environment variable CLING_OPTS
> +  # (for jupyter-cling-kernel)
> +  flags = [
> +    "-nostdinc"
> +    "-nostdinc++"
> +    "-I" "${gcc-unwrapped}/include/c++/9.3.0"

Great! To make this more robust I just brought the gnarly compiler/sed command over directly so the include paths should always match. Going to resolve this now.
