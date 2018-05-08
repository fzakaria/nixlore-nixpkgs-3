From: "tmplt" <tmplt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: geant4 derivations cannot be built in a sandbox
Date: Tue, 08 May 2018 02:14:15 +0000
Message-ID: <39766.c387262839@nixpkgs.nixlore.dev>
In-Reply-To: <39766@nixpkgs.nixlore.dev>
References: <39766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39766#issuecomment-387262839
X-GitHub-Login: tmplt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Working from `lhapdf` I came up with the following for when it comes to the datasets:
```nix
{ stdenv, fetchurl }:

let
  mkDataset = { name, version, sha256, envvar}:
    stdenv.mkDerivation {
      inherit name version;

      src = fetchurl {
        url = "https://geant4-data.web.cern.ch/geant4-data/datasets/${name}.${version}.tar.gz";
        inherit sha256;
      };

      preferLocalBuild = true;

      installPhase = ''
        cp -R data/ $out/
      '';

      setupHook = writeTextFile {
        name = "setup-hook.sh";
        text = ''
          @name@ () {
            export G4@envvar@DATA="@out@"
          }

          postHooks+=(@name@)
        '';
      };
    };
in
  stdenv.lib.mapAttrs mkDataset {
    # If name and envvar is common, specify rec to set name = envvar.
    { name = "G4NDL"; version = "4.5"; envvar = "NEUTRONHP"; }
    { name = "G4EMLOW"; version = "7.3"; envvar = "LE"; }
    { name = "G4PhotonEvaporation"; version = "5.2"; envvar = "LEVELGAMMA"; }
    { name = "G4RadioactiveDecay"; version = "5.2"; envvar = "RADIOACTIVE"; }
    { name = "G4SAIDDATA"; version = "1.1"; envvar = "SAIDXS"; }
    { name = "G4NEUTRONXS"; version = "1.4"; envvar = "NEUTRONXS"; }
    { name = "G4ABLA"; version = "3.1"; envvar = "ABLA"; }
    { name = "G4PII"; version = "1.3"; envvar = "PII"; }
    { name = "G4ENSDFSTATE"; version = "2.2"; envvar = "ENSDFSTATE"; }
    { name = "G4RealSurface"; version = "2.1"; envvar = "REALSURFACE"; }
  }
```
This wont work as I haven't figured out how to map sets, and because I have omitted the sha256. Am I on the right path?
