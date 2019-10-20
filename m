From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sanoid WIP
Date: Sun, 20 Oct 2019 04:22:29 +0000
Message-ID: <71423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71423
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
{lib, stdenv, fetchFromGitHub, bash, makeWrapper, pv, mbuffer, perl, zfs, fetchpatch}:
let
  perlp = perl.withPackages (p: [ p.CaptureTiny p.ConfigIniFiles ]);
  binaryDeps = [ pv mbuffer perlp zfs ]; #TODO assert version is inline with kernel?
  fetchGitHubJSON = file: fetchFromGitHub { inherit (lib.importJSON file) owner repo rev sha256; };
in
  stdenv.mkDerivation {
    pname = "sanoid";
    #version = "v2.0.2";
    version = "master";

    # example: nix-shell -p nix-prefetch-github --run 'nix-prefetch-github jimsalterjrs sanoid --rev master > sanoid.json' 
    src = fetchGitHubJSON ./sanoid.json; 

    nativeBuildInputs = [ makeWrapper ];

    patches = [
      (fetchpatch {
        name = "fix-wait-any.patch";
        url = "https://patch-diff.githubusercontent.com/raw/jimsalterjrs/sanoid/pull/399.patch";
        sha256 = "sha256:16hlwcbcb8h3ar1ywd2bzr3h3whgbcfk6walmp8z6j74wbx81aav";
        })
      ];

    #TODO wrapphase
    installPhase = ''
      runHook preInstall
      cp -r . $out

      sed -ie "s,.\+bin/perl,#!${perlp}/bin/perl," $out/syncoid # stolen from x2goserver
      wrapProgram $out/syncoid \
        `# hmm this might cause problems for user configs` \
        --add-flags "--configdir=\"$out\"" \
        --prefix PATH : ${lib.makeBinPath binaryDeps}

      sed -ie "s,.\+bin/perl,#!${perlp}/bin/perl," $out/sanoid # stolen from x2goserver
      wrapProgram $out/sanoid \
        `# hmm this might cause problems for user configs` \
        --add-flags "--configdir=\"$out\"" \
        --prefix PATH : ${lib.makeBinPath binaryDeps}

      sed -ie "s,.\+bin/perl,#!${perlp}/bin/perl," $out/findoid # stolen from x2goserver
      wrapProgram $out/findoid \
        --prefix PATH : ${lib.makeBinPath binaryDeps}


      runHook postInstall
      '';

    }
```

cc @Nekroze

---
GitHub: https://github.com/NixOS/nixpkgs/issues/71423
