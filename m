From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] del mesa-darwin: fossil (2012 version)
Date: Sat, 07 Jul 2018 16:34:16 +0000
Message-ID: <43145.c403227402@nixpkgs.nixlore.dev>
In-Reply-To: <43145@nixpkgs.nixlore.dev>
References: <43145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43145#issuecomment-403227402
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You seem to have just removed the expression without removing the package calls.

```ShellSession
$ rg libGLDarwin
pkgs/top-level/all-packages.nix
10888:  libGL = libGLDarwinOr mesa_noglu.stubs;
10891:  libGLU = libGLDarwinOr mesa_glu;
10897:  libGLU_combined = libGLDarwinOr (buildEnv {
10904:  libGL_driver = libGLDarwinOr mesa_drivers;
10908:  libGLDarwin = callPackage ../development/libraries/mesa-darwin {
10914:  libGLDarwinOr = alternative: if stdenv.isDarwin then libGLDarwin else alternative;
```

Also I would like to hear from @cstrahan or someone if this relict is still needed.
