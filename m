From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: command-not-found database may provide useless suggestions
Date: Sat, 17 Jun 2017 01:39:43 +0000
Message-ID: <26661.c309183123@nixpkgs.nixlore.dev>
In-Reply-To: <26661@nixpkgs.nixlore.dev>
References: <26661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26661#issuecomment-309183123
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMHO there's not a lot you can do when packages are providing bad links. I guess you're suggesting doing something along the lines of verifying symlinks which I suppose would be fine but it's a fairly rare case isn't it? Somebody can patch mariadb to rm /bin/rcmysql perhaps but it really is mariadb's problem.

I would really suggest people look at [nix-index](https://github.com/bennofs/nix-index). It is similar to command-not-found but also allows you to lookup paths that are outside of the /bin folder.

For a while, I've though Nixpkgs should have an additional meta attribute called ```expectedPaths``` that is just a list of paths that should be installed to that package. If an expected path isn't in the output, the builder will fail in the test phase. It would give an assurance that that path is expected by the user and implies that consumers of that package can rely on it being there. For example in hello:

```nix
{ stdenv, fetchurl }:

stdenv.mkDerivation rec {
  name = "hello-2.10";

  src = fetchurl {
    url = "mirror://gnu/hello/${name}.tar.gz";
    sha256 = "0ssi1wpaf7plaswqqjwigppsg5fyh99vdlb9kzl7c9lng89ndq1i";
  };

  doCheck = true;

  meta = {
    description = "A program that produces a familiar, friendly greeting";
    longDescription = ''
      GNU Hello is a program that prints "Hello, world!" when you run it.
      It is fully customizable.
    '';
    homepage = http://www.gnu.org/software/hello/manual/;
    license = stdenv.lib.licenses.gpl3Plus;
    maintainers = [ stdenv.lib.maintainers.eelco ];
    platforms = stdenv.lib.platforms.all;
    expectedPaths = [ "bin/hello" ];
  };
}
```

You would be fine to leave it empty and to have files in the derivation that aren't explicitly listed but you would also not have that assurance. ```command-not-found``` could then use this to prioritize expected paths like rcmysql in mysql over unexpected paths like in mariadb.
