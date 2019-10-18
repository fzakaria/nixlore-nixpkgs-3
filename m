From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cocotb: init at 1.2.0
Date: Fri, 18 Oct 2019 17:30:47 +0000
Message-ID: <71288.rc336598021@nixpkgs.nixlore.dev>
In-Reply-To: <71288.rc336595732@nixpkgs.nixlore.dev>
References: <71288@nixpkgs.nixlore.dev> <71288.rc336595732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71288#discussion_r336598021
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

I'm not familiar with cocotb, and the `shell command -v` is probably the proper thing to do.

But which won't become a runtime dependency, just a build-time one.
