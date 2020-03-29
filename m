From: "Moredread" <Moredread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] adr-tools: init at 3.0.0
Date: Sun, 29 Mar 2020 18:55:19 +0000
Message-ID: <57901.rc399838050@nixpkgs.nixlore.dev>
In-Reply-To: <57901.patch.a5e87ce91c27@nixpkgs.nixlore.dev>
References: <57901@nixpkgs.nixlore.dev> <57901.patch.a5e87ce91c27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57901#discussion_r399838050
X-GitHub-Login: Moredread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/adr-tools/default.nix b/pkgs/tools/misc/adr-tools/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  };
> +
> +  patches = [ ./Makefile.patch ];
> +
> +  propagatedBuildInputs = [ getopt bashInteractive ];
> +
> +  buildPhase = ''
> +    patchShebangs src/

I think this done automatically, or is this needed for the check phase?
