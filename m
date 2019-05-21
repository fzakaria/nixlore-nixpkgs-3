From: "d3rped" <d3rped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] krita: fixed missing python path
Date: Tue, 21 May 2019 07:37:42 +0000
Message-ID: <61653.rc285887524@nixpkgs.nixlore.dev>
In-Reply-To: <61653.rc285800160@nixpkgs.nixlore.dev>
References: <61653@nixpkgs.nixlore.dev> <61653.rc285800160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61653#discussion_r285887524
X-GitHub-Login: d3rped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/krita/default.nix b/pkgs/applications/graphics/krita/default.nix
> @@ -44,6 +44,12 @@ mkDerivation rec {
>      "-DCMAKE_BUILD_TYPE=RelWithDebInfo"
>    ];
>  
> +  postInstall = ''
> +    for i in $out/bin/*; do
> +      wrapProgram $i --prefix PYTHONPATH : "$PYTHONPATH"

I'm slightly confused on how it is supposed to be used. (syntax wise)
It should probably be used like this:
`wrapPythonProgramsIn "$out/bin" "$out $buildInputs"`
right (though I can probably remove the second $out)?

Taking a look at [mk-python-derivation.nix](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/interpreters/python/mk-python-derivation.nix) which is used by [buildPythonPackage](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/interpreters/python/build-python-package.nix) I'm not quite sure where `pythonPath` normally comes from. (it seems to be deprecated and should in most cases be empty (and is otherwise added to `propagatedBuildInputs`), the wrapper calls [wrapPythonPrograms](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/interpreters/python/wrap.sh#L3) in it's [postFixup](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/interpreters/python/mk-python-derivation.nix#L103) phase nonetheless...)

Otherwise this seems to be exactly what I've been looking for.

Update:
I'm definitely doing something wrong... at least it doesn't work the way I expected it.
