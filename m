From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Octave 5.2.0 fails to build after latest update of dependencies: relink 'libinterp/liboctinterp.la' with the above command before installing it
Date: Fri, 01 May 2020 11:33:12 +0000
Message-ID: <86284.c622353703@nixpkgs.nixlore.dev>
In-Reply-To: <86284@nixpkgs.nixlore.dev>
References: <86284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86284#issuecomment-622353703
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fusion809 please refer to the docs: https://nixos.org/nix/manual/#sec-nix-build

As for your attempt at making octave available with sympy. I use this overlay in my `configuration.nix`.

```nix
      # GNU Octave wrapper package with appropriate python environment
      # for sym package
      (
        self: super: {
          octave-wrapped = super.symlinkJoin rec {
            name = "octave-wrapped";
            paths = [ super.octave ];
            pythonEnv = super.python3.withPackages(ps: [
              ps.sympy
            ]);
            nativeBuildInputs = [ super.makeWrapper ];
            # along with some fixes to the desktop file
            postBuild = ''
              cp -L $out/bin/octave $out/bin/octave.tmp
              mv -f $out/bin/octave.tmp $out/bin/octave
              wrapProgram $out/bin/octave --prefix PATH : ${pythonEnv}/bin
              cp -L $out/share/applications/org.octave.Octave.desktop $out/share/applications/org.octave.Octave.desktop.tmp
              mv -f $out/share/applications/org.octave.Octave.desktop.tmp $out/share/applications/org.octave.Octave.desktop
              substituteInPlace $out/share/applications/org.octave.Octave.desktop \
                --replace "Terminal=false" "Terminal=true" \
                --replace "octave --gui" octave
            '';
          };
        }
      )
```


Put it as explained here: https://nixos.org/nixos/options.html#overlays and add `octave-wrapped` to your environment packages. This won't trigger a rebuild as it's reusing the normal `octave` derivation.
