From: "majidaldo" <majidaldo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mkShell needs more documentation in the manual
Date: Mon, 05 Jun 2023 14:28:20 +0000
Message-ID: <58624.c1576913763@nixpkgs.nixlore.dev>
In-Reply-To: <58624@nixpkgs.nixlore.dev>
References: <58624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58624#issuecomment-1576913763
X-GitHub-Login: majidaldo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 



> As mentioned above:
> 
> > there is `inputsFrom`, that allows you to inherit inputs from other packages
> > https://github.com/NixOS/nixpkgs/blob/d0017d7b7e0d36ec7c905ab75b59494eb36fb2d0/pkgs/build-support/mkshell/default.nix#L14-L20
> 
> That means that if you do
> 
> ```nix
> pkgs.mkShell {
> 	inputsFrom = [
> 		pkgs.foo
> 		pkgs.bar
> 	];
> 
> 	nativeBuildInputs = [
> 		pkgs.qux
> 	];
> }
> ```
> 
> The result will be the same as if you did:
> 
> ```nix
> pkgs.mkShell {
> 	buildInputs = [
> 	]
> 	++ pkgs.foo.buildInputs or []
> 	++ pkgs.bar.buildInputs or [];
> 
> 	nativeBuildInputs = [
> 		pkgs.qux
> 	]
> 	++ pkgs.foo.nativeBuildInputs or []
> 	++ pkgs.bar.nativeBuildInputs or [];
> 
> 	propagatedBuildInputs = [
> 	]
> 	++ pkgs.foo.propagatedBuildInputs or []
> 	++ pkgs.bar.propagatedBuildInputs or [];
> 
> 	propagatedNativeBuildInputs = [
> 	]
> 	++ pkgs.foo.propagatedNativeBuildInputs or []
> 	++ pkgs.bar.propagatedNativeBuildInputs or [];
> }
> ```

very helpful! [shellHooks ](https://github.com/NixOS/nixpkgs/pull/63701)too.
