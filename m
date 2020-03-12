From: "jerengie" <jerengie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.slither-analyzer: fixed dependencies (+1 package)
Date: Thu, 12 Mar 2020 08:04:53 +0000
Message-ID: <82346.rc391453699@nixpkgs.nixlore.dev>
In-Reply-To: <82346.rc391427576@nixpkgs.nixlore.dev>
References: <82346@nixpkgs.nixlore.dev> <82346.rc391427576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82346#discussion_r391453699
X-GitHub-Login: jerengie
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

If used as a standalone tool, yes. 
I am not aware of any nix package that depends on this besides `slither-analyzer`, which also includes this `postFixup`.
