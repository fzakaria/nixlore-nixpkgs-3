From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dnnl: init at 1.0.2
Date: Tue, 10 Sep 2019 23:53:51 +0000
Message-ID: <68014.rc323009623@nixpkgs.nixlore.dev>
In-Reply-To: <68014.rc322845536@nixpkgs.nixlore.dev>
References: <68014@nixpkgs.nixlore.dev> <68014.rc322845536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68014#discussion_r323009623
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/dnnl/default.nix b/pkgs/development/libraries/dnnl/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  # the test executables aren't able to find libmkldnn.so through LD_LIBRARY_PATH, so patch them.
> +  checkInputs = [ autoPatchelfHook ];
> +  preCheck = ''
> +    addAutoPatchelfSearchPath $PWD/src
> +    autoPatchelf tests examples
> +  '';
> +

even then it works, I can't work it out. I even messed around to get it to run tree in the checkphase and all the files look identical
