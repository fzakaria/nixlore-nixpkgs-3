From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dnnl: init at 1.0.2
Date: Wed, 11 Sep 2019 00:54:46 +0000
Message-ID: <68014.rc323020868@nixpkgs.nixlore.dev>
In-Reply-To: <68014.rc322845536@nixpkgs.nixlore.dev>
References: <68014@nixpkgs.nixlore.dev> <68014.rc322845536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68014#discussion_r323020868
X-GitHub-Login: jonringer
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

well, if it works, then it works. I just remember getting the "libdnn.so" cannot be found error
