From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cocotb: init at 1.2.0
Date: Fri, 18 Oct 2019 18:28:38 +0000
Message-ID: <71288.rc336621826@nixpkgs.nixlore.dev>
In-Reply-To: <71288.rc336595732@nixpkgs.nixlore.dev>
References: <71288@nixpkgs.nixlore.dev> <71288.rc336595732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71288#discussion_r336621826
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cocotb/default.nix b/pkgs/development/python-modules/cocotb/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    # POSIX portability (TODO: upstream this)
> +    for f in \
> +      cocotb/share/makefiles/Makefile.* \
> +      cocotb/share/makefiles/simulators/Makefile.*
> +    do
> +      substituteInPlace $f --replace 'shell which' 'shell command -v'
> +    done
> +  '';

cocotb installs these Makefiles into `$out` and they're used when doing a simulation workflow with it.
