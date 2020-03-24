From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.slither-analyzer: fixed dependencies (+1 package)
Date: Tue, 24 Mar 2020 19:50:26 +0000
Message-ID: <82346.rc397419619@nixpkgs.nixlore.dev>
In-Reply-To: <82346.rc391427576@nixpkgs.nixlore.dev>
References: <82346@nixpkgs.nixlore.dev> <82346.rc391427576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82346#discussion_r397419619
X-GitHub-Login: asymmetric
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

> does the package also shell out to solc? if it does, then this wont work if someone imports this as a package.

@jonringer why is that?
