From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bindery: init at 1.56.0
Date: Wed, 11 Nov 2026 06:03:27 +0000
Message-ID: <581268.rc4534553945@nixpkgs.nixlore.dev>
In-Reply-To: <581268.patch.2d6333154a9c@nixpkgs.nixlore.dev>
References: <581268@nixpkgs.nixlore.dev> <581268.patch.2d6333154a9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581268#discussion_r4534553945
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261111060327.u-ExutjdbMs6GSWTnmmae-RcYrAm3swtdnAbSpgmzu8@z>

> diff --git a/pkgs/by-name/bi/bindery/package.nix b/pkgs/by-name/bi/bindery/package.nix
> @@ -0,0 +1,134 @@
> [...]
> +
> +    # tests locate their testdata relative to the source tree
> +    export GOFLAGS=''${GOFLAGS//-trimpath/}
> +
> +    go test ./... -vet=off -p "$NIX_BUILD_CORES" -skip '${skipTestsRegex}'
> +
> +    runHook postCheck
> +  '';

suggestion(non-blocking): There are additional helpers for skipping specific tests. If there are no other blockers, do we need to overwrite the whole checkPhase? I would say the GOFLAGS for tests specifically go into `preCheck` (otherwise `env.GOFLAGS` if they are to be used in the main build as well), and the tests are disabled in `checkFlags = [ "-skip=<regex>" ];`. Maybe that is just a matter of taste, though.
