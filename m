From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dnnl: init at 1.1.2
Date: Sun, 12 Jan 2020 20:23:22 +0000
Message-ID: <74893.rc365608106@nixpkgs.nixlore.dev>
In-Reply-To: <74893.rc365540807@nixpkgs.nixlore.dev>
References: <74893@nixpkgs.nixlore.dev> <74893.rc365540807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74893#discussion_r365608106
X-GitHub-Login: jonringer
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

if that's the cause, then do the autoPatchelfHook, but let it do it's thing during the  fixup phase instead of the installCheck
