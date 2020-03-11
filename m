From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] http2tcp: init at 0.5
Date: Wed, 11 Mar 2020 17:31:31 +0000
Message-ID: <81895.rc391142966@nixpkgs.nixlore.dev>
In-Reply-To: <81895.patch.c550043dc695@nixpkgs.nixlore.dev>
References: <81895@nixpkgs.nixlore.dev> <81895.patch.c550043dc695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81895#discussion_r391142966
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/http2tcp/default.nix b/pkgs/tools/networking/http2tcp/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +  dontBuild = true;
> +
> +  installPhase = ''
> +    mkdir -p $out/{bin,share/${pname}}
> +    cp http2tcp* $out/bin
> +    cp Protocol $out/share/${pname}/
> +  '';

this doesn't look to be a normal python installation, you probably want to wrap the program with a python interpreter using python.withPackage https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#pythonwithpackages-function
