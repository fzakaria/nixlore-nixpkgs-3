From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pythonPackages.deeplabcut: init at 2.1.6
Date: Thu, 06 Jun 2019 14:03:36 +0000
Message-ID: <61253.rc291198655@nixpkgs.nixlore.dev>
In-Reply-To: <61253.r246584792@nixpkgs.nixlore.dev>
References: <61253@nixpkgs.nixlore.dev> <61253.r246584792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61253#discussion_r291198655
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wxPython/4.0.nix b/pkgs/development/python-modules/wxPython/4.0.nix
> @@ -1,35 +1,83 @@
> [...]
> +  ]
> +    ++ (lib.optionals (!stdenv.isDarwin) [  (wxGTK.gtk) ])
> +    ++ (lib.optional openglSupport pyopengl);
> +
> +  hardeningDisable = [ "format" ];
> +
> +  preConfigure = lib.optionalString (!stdenv.isDarwin) ''
> +    export DOXYGEN=${doxygen}/bin/doxygen

Might as well have
```nix
stdenv.mkDerivation {
  # ...
  DOXYGEN = "${doxygen}/bin/doxygen";
  # ...
}
```
