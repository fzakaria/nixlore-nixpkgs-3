From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.slither-analyzer: fixed dependencies (+1 package)
Date: Thu, 12 Mar 2020 06:46:05 +0000
Message-ID: <82346.rc391427576@nixpkgs.nixlore.dev>
In-Reply-To: <82346.patch.b4ffba975cb6@nixpkgs.nixlore.dev>
References: <82346@nixpkgs.nixlore.dev> <82346.patch.b4ffba975cb6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82346#discussion_r391427576
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/crytic-compile/default.nix b/pkgs/development/python-modules/crytic-compile/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  
> +  nativeBuildInputs = [ makeWrapper ];
> +  propagatedBuildInputs = [ pysha3 setuptools ];
> +
> +  postFixup = ''
> +    wrapProgram $out/bin/crytic-compile \
> +      --prefix PATH : "${lib.makeBinPath [ solc ]}"
> +  '';

does the package also shell out to solc? if it does, then this wont work if someone imports this as a package.
