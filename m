From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cocotb: init at 1.2.0
Date: Fri, 18 Oct 2019 17:26:31 +0000
Message-ID: <71288.rc336596278@nixpkgs.nixlore.dev>
In-Reply-To: <71288.rc336595732@nixpkgs.nixlore.dev>
References: <71288@nixpkgs.nixlore.dev> <71288.rc336595732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71288#discussion_r336596278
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

If it was just tests, then I would agree, but this would force every external use of cocotb to run simulations using Nix to include `which` as a dependency, which I think is undesirable (they already have to add an appropriate Verilog/VHDL simulator to the PATH).
