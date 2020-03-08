From: "fishi0x01" <fishi0x01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] creddump: init at 0.3
Date: Sun, 08 Mar 2020 22:51:29 +0000
Message-ID: <78483.rc389414289@nixpkgs.nixlore.dev>
In-Reply-To: <78483.rc389347437@nixpkgs.nixlore.dev>
References: <78483@nixpkgs.nixlore.dev> <78483.rc389347437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78483#discussion_r389414289
X-GitHub-Login: fishi0x01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/creddump/default.nix b/pkgs/tools/security/creddump/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  # No setup.py is available
> +  dontBuild = true;
> +  doCheck = false;
> +  pythonPath = with python2Packages; [ pycrypto ];
> +  buildInput = [ python2 ];
> +
> +  installPhase = ''
> +    mkdir -p $out/bin

I just found a [thread](https://discourse.nixos.org/t/what-is-the-difference-between-placeholder-out-and-out/4862) which claims to avoid `placeholder` if possible, as it is designed to be used for edge cases in which you need to reference `$out` outside of classic places like `buildPhase` or `installPhase`. However, I cannot really find a good reason for that claim inside the [referenced documentation](https://nixos.org/nix/manual/#ssec-relnotes-2.0) :(

Anyways I also do not really see a downside using `placeholder`, so I do not mind applying it here :+1:
