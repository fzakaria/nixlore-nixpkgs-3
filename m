From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add vit
Date: Sun, 20 Sep 2015 08:16:47 +0000
Message-ID: <8653.c141757891@nixpkgs.nixlore.dev>
In-Reply-To: <8653@nixpkgs.nixlore.dev>
References: <8653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8653#issuecomment-141757891
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Had a quick look at the expression and did manage to get a bit further:

``` perl
{ pkgs, fetchgit, stdenv, makeWrapper, taskwarrior, ncurses
, perl, perlPackages }:

let
  version = "1.2";
in
stdenv.mkDerivation {
  name = "vit-${version}";

  src = fetchgit {
    url = "https://git.tasktools.org/scm/ex/vit.git";
    rev = "7d0042ca30e9d09cfbf9743b3bc72096e4a8fe1e";
    sha256 = "92cad7169b3870145dff02256e547ae270996a314b841d3daed392ac6722827f";
  };

  preConfigure = ''
    substituteInPlace Makefile.in \
      --replace sudo ""
    substituteInPlace configure \
      --replace /usr/bin/perl ${perl}/bin/perl
  '';

  postInstall = ''
    wrapProgram $out/bin/vit --prefix PERL5LIB : $PERL5LIB
  '';

  buildInputs = [ taskwarrior ncurses makeWrapper perlPackages.Curses perl ];

  meta = {
    description = "Visual Interactive Taskwarrior";
    maintainers = with pkgs.lib.maintainers; [ matthiasbeyer ];
    platforms = pkgs.lib.platforms.linux;
    license = pkgs.lib.licenses.gpl3;
  };
}
```

With this I can somewhat run vit:

```
rycee@beta:~/devel/nixpkgs$ ./result/bin/vit -help
usage: vit [switches] [task_args]
  -audit     print task commands to vit_audit.log
  -titlebar  sets the xterm titlebar to "vit-1.2 (20150920)"
  task_args  any set of task commandline args that print an "ID" column
rycee@beta (✗ 1):~/devel/nixpkgs$
```

but when I run without any arguments I only get a black screen.
