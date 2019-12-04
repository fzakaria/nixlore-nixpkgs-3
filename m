From: "andrew-d" <andrew-d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gvisor: init at 2019-11-14
Date: Wed, 04 Dec 2019 07:21:33 +0000
Message-ID: <73097.rc353581197@nixpkgs.nixlore.dev>
In-Reply-To: <73097.rc352788795@nixpkgs.nixlore.dev>
References: <73097@nixpkgs.nixlore.dev> <73097.rc352788795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73097#discussion_r353581197
X-GitHub-Login: andrew-d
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

@flokli - Done! And confirmed that it works in the NixOS test as well.
