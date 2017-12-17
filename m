From: "mboujong" <mboujong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: hunspell support for german spelling
Date: Sun, 17 Dec 2017 21:27:51 +0000
Message-ID: <32777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32777
X-GitHub-Login: mboujong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

modify nixpkgs/pkgs/development/libraries/hunspell/dictionaries.nix

add mkDictFromGitHub
add de-de

### Steps to reproduce

mkDictFromGitHub =
    { shortName, srcs, shortDescription, longDescription, dictFileName }:
    stdenv.mkDerivation rec {
      name = "hunspell-dict-${shortName}-wooorm-${version}";
      version = "20161207";

      inherit srcs;

      phases = ["unpackPhase" "installPhase"];
      sourceRoot = ".";
      # Copy files stripping until first dash (path and hash)
      unpackCmd = "cp $curSrc \${curSrc##*-}";
      installPhase = ''
        # hunspell dicts
        install -dm755 "$out/share/hunspell"
        install -m644 ${dictFileName}.dic "$out/share/hunspell/"
        install -m644 ${dictFileName}.aff "$out/share/hunspell/"
        # myspell dicts symlinks
        install -dm755 "$out/share/myspell/dicts"
        ln -sv "$out/share/hunspell/${dictFileName}.dic" "$out/share/myspell/dicts/"
        ln -sv "$out/share/hunspell/${dictFileName}.aff" "$out/share/myspell/dicts/"
      '';

  de-de = mkDictFromGitHub {
    shortName = "de-de";
	dictFileName = "de_DE";
    	shortDescription = "German";
	longDescription = ''Korrektur der Rechtschreibung für deutsche Sprache'';
    srcs = [
      (fetchurl {
        url = "https://github.com/wooorm/dictionaries/blob/master/dictionaries/de/index.aff";
        sha256 = "c8e3160dc0cedd0f17c2a0d02644a7042ef30e73e8b86e37d8cbb7f55e7e5c4a";
      })
      (fetchurl {
        url = "https://github.com/wooorm/dictionaries/blob/master/dictionaries/de/index.dic";
        sha256 = "b35f89c991e3dfb81ca7bb38f88ab6f02cb9cf7a226cfc424abc0e06502fb287";
      })
    ];

## Technical details

- system: `"x86_64-linux"`
 - host os: `Linux 4.9.68, NixOS, 17.09.2378.af7e47921c4 (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.15`
 - channels(marc): `""`
 - channels(root): `"nixos-17.09.2378.af7e47921c4"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/32777
