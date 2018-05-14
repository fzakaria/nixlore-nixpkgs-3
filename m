From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [RFC] pythonPackages.libnl: init+bump at 3.4.0
Date: Mon, 14 May 2018 11:25:48 +0000
Message-ID: <40470.rc187917040@nixpkgs.nixlore.dev>
In-Reply-To: <40470@nixpkgs.nixlore.dev>
References: <40470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40470#discussion_r187917040
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/libnl/default.nix b/pkgs/development/python-modules/libnl/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  configurePhase = ''
> +    runHook preConfigure
> +    ./configure
> +    runHook postConfigure
> +  '';
> +
> +  postConfigure=''
> +    cd python

Maybe we should have a python output in `libnl` instead? What python versions does libnl support at the moment?
