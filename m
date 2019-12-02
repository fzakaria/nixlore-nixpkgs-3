From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gvisor: init at 2019-11-14
Date: Mon, 02 Dec 2019 19:37:47 +0000
Message-ID: <73097.rc352788795@nixpkgs.nixlore.dev>
In-Reply-To: <73097.patch.3147b0a09ec9@nixpkgs.nixlore.dev>
References: <73097@nixpkgs.nixlore.dev> <73097.patch.3147b0a09ec9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73097#discussion_r352788795
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/gvisor/default.nix b/pkgs/applications/virtualization/gvisor/default.nix
> @@ -0,0 +1,103 @@
> [...]
> +  };
> +
> +  buildAttrs = {
> +    # The 'do' subcommand of gvisor assumes that various utilities are
> +    # available in the $PATH; patch these now.
> +    patches = [ ./gvisor-do-paths.patch ];
> +    postPatch = ''
> +      substituteInPlace runsc/cmd/do.go \

For the sake of maintainability:

Could we just do a `wrapProgram $out/bin/runsc --prefix PATH : ${stdenv.lib.makeBinPath [ iproute iptables procps ]}` in `installPhase`, instead of patching the source code?
