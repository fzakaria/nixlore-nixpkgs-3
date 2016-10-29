From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Using Cabal packages from source
Date: Sat, 29 Oct 2016 16:06:21 +0000
Message-ID: <19958.c257099923@nixpkgs.nixlore.dev>
In-Reply-To: <19958@nixpkgs.nixlore.dev>
References: <19958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19958#issuecomment-257099923
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cabal2nix can do this already:

```
$ cabal2nix git://github.com/NixOS/cabal2nix.git
Initialized empty Git repository in /tmp/git-checkout-tmp-HlgP0psm/cabal2nix/.git/
remote: Counting objects: 57, done.
remote: Compressing objects: 100% (54/54), done.
remote: Total 57 (delta 1), reused 19 (delta 0), pack-reused 0
Unpacking objects: 100% (57/57), done.
From git://github.com/NixOS/cabal2nix
 * branch            HEAD       -> FETCH_HEAD
Switched to a new branch 'fetchgit'
removing `.git'...

git revision is 4bcc8aeab6d2adbf8fb99c29ea6558aca2e3d7c6
path is /nix/store/l08l2q3jnlrd8kg1s3jiczcz4pgcdxma-cabal2nix
git human-readable version is -- none --
Commit date is 2016-10-29 14:37:33 +0200
hash is 05ddjfcsdarqpasc8klv9xbl21sxz0616xpyb0f9gqxx8jwz0jb6
{ mkDerivation, aeson, ansi-wl-pprint, base, bytestring, Cabal
, containers, deepseq, directory, distribution-nixpkgs, fetchgit
, filepath, hackage-db, language-nix, lens, monad-par
, monad-par-extras, mtl, optparse-applicative, pretty, process, SHA
, split, stdenv, text, time, transformers, utf8-string, yaml
}:
mkDerivation {
  pname = "cabal2nix";
  version = "2.0.3";
  src = fetchgit {
    url = "git://github.com/NixOS/cabal2nix.git";
    sha256 = "05ddjfcsdarqpasc8klv9xbl21sxz0616xpyb0f9gqxx8jwz0jb6";
    rev = "4bcc8aeab6d2adbf8fb99c29ea6558aca2e3d7c6";
  };
  isLibrary = true;
  isExecutable = true;
  libraryHaskellDepends = [
    aeson ansi-wl-pprint base bytestring Cabal containers deepseq
    directory distribution-nixpkgs filepath hackage-db language-nix
    lens optparse-applicative pretty process SHA split text
    transformers yaml
  ];
  executableHaskellDepends = [
    aeson ansi-wl-pprint base bytestring Cabal containers deepseq
    directory distribution-nixpkgs filepath hackage-db language-nix
    lens monad-par monad-par-extras mtl optparse-applicative pretty
    process SHA split text time transformers utf8-string yaml
  ];
  homepage = "https://github.com/nixos/cabal2nix#readme";
  description = "Convert Cabal files into Nix build instructions";
  license = stdenv.lib.licenses.bsd3;
}
```
