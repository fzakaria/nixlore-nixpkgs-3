From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cocotb: init at 1.2.0
Date: Fri, 18 Oct 2019 17:25:05 +0000
Message-ID: <71288.rc336595732@nixpkgs.nixlore.dev>
In-Reply-To: <71288.patch.2924904d95e9@nixpkgs.nixlore.dev>
References: <71288@nixpkgs.nixlore.dev> <71288.patch.2924904d95e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71288#discussion_r336595732
X-GitHub-Login: jonringer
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

another option could be
```
  nativeBuildInputs = [ which ];
```
this will add which to PATH during build
