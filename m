From: "Moredread" <Moredread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] adr-tools: init at 3.0.0
Date: Fri, 22 Mar 2019 17:15:10 +0000
Message-ID: <57901.rc268263630@nixpkgs.nixlore.dev>
In-Reply-To: <57901.patch.a5e87ce91c27@nixpkgs.nixlore.dev>
References: <57901@nixpkgs.nixlore.dev> <57901.patch.a5e87ce91c27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57901#discussion_r268263630
X-GitHub-Login: Moredread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/adr-tools/default.nix b/pkgs/tools/misc/adr-tools/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  src = fetchzip {
> +    url = "https://github.com/npryce/adr-tools/archive/${version}.tar.gz";
> +    sha256 = "1igssl6853wagi5050157bbmr9j12703fqfm8cd7gscqwjghnk14";
> +  };
> +
> +  buildInputs = [];
> +
> +  dontBuild = true;

As we privately discussed, the package runs tests when running `make`.

If you can get it working I think it would be good to run them in the test phase.
