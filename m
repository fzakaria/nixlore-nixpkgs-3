From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dnnl: init at 1.1.2
Date: Sun, 12 Jan 2020 17:54:46 +0000
Message-ID: <74893.rc365599888@nixpkgs.nixlore.dev>
In-Reply-To: <74893.rc365540807@nixpkgs.nixlore.dev>
References: <74893@nixpkgs.nixlore.dev> <74893.rc365540807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74893#discussion_r365599888
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/dnnl/default.nix b/pkgs/development/libraries/dnnl/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  checkInputs = [ autoPatchelfHook ];
> +
> +  # The test executables aren't able to find libmkldnn.so through
> +  # LD_LIBRARY_PATH, so patch them.
> +  doCheck = true;
> +  preCheck = ''
> +    addAutoPatchelfSearchPath $PWD/src
> +    autoPatchelf tests examples

I started digging into it, but I wasn't able to get this to work with `LD_LIBRARY_PATH`. It looks like the test driver re-launches with a subprocess or something that cleans out the var (???) and it doesn't get caught, hence the original comment by @alexarice about the `LD_LIBRARY_PATH` env var not working.  

I did upstream the patch on the shell to Intel, who says they'll release it in 1.2.0, so at least we can clean that part of the packaging up eventually.

@GrahamcOfBorg build dnnl
