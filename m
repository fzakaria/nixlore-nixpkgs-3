From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [RFC] pythonPackages.libnl: init+bump at 3.4.0
Date: Sat, 19 May 2018 05:18:31 +0000
Message-ID: <40470.rc189425614@nixpkgs.nixlore.dev>
In-Reply-To: <40470.rc189425073@nixpkgs.nixlore.dev>
References: <40470@nixpkgs.nixlore.dev> <40470.rc189425073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40470#discussion_r189425614
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/libnl/default.nix b/pkgs/os-specific/linux/libnl/default.nix
> @@ -1,25 +1,41 @@
> [...]
> +  postBuild = lib.optionalString (pythonSupport) ''
> +      cd python
> +      ${python}/bin/python setup.py install --prefix=../pythonlib
> +      cd -
> +  '';
> +
> +  postFixup = lib.optionalString pythonSupport ''
> +    mv "pythonlib/" "$py"

I had tried several times but I could never get moveToOutput to do anything. I wonder if I don't get the usag right.
