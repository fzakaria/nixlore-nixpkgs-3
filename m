From: "KoviRobi" <KoviRobi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] icon-lang: fix build
Date: Mon, 02 Mar 2020 17:07:18 +0000
Message-ID: <80714.c593509099@nixpkgs.nixlore.dev>
In-Reply-To: <80714@nixpkgs.nixlore.dev>
References: <80714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80714#issuecomment-593509099
X-GitHub-Login: KoviRobi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I know bash quoting is notoriously weird, but I think the change to `noweb` isn't right, let me think out loud (apologies, it isn't meant to be patronising, all the steps surprised me apart from the first one)

- `"cmd ${var[@]}"` does `cmd "${var[0]}" "${var[1]" ... "${var[n]}"`, so I can see why `make "''${installFlags[@]}" install-man` (note, in a doubly single-quoted string in nix, hence the `''${...}`) would make sense.
- I had no idea what `"prefix ${var[@]} suffix"` does, so I checked (in bash):
  ```
  print_args() {
      for a in "$@"; do
          echo $a
      done
  }
  typeset -a var=(1 2 3 4)
  print_args "hello ${var[@]} world"
  ```
  gives
  ```
  hello 1
  2
  3
  4 world
  ```

  So doing make "''${installFlags[@]} install-man" wouldn't make sense, because it would be like
  ```
  make "VAR1=VAL1" "VAR2=VAL2" ... "VARN=VALN install-man"
  ```
  I.e. it would just make the default target! Except, it gets even worse:
- Turns out nix passes lists as space-separated values, so `installFlags` isn't an array, it's a single string:
  ```
  print_args "${installFlags[@]} install-man"
  ```
  gives (I have used `${placeholder out}` instead of `$out` hence the root-relative hashes)
  ```
  BIN=/1rz4g4znpzjwh1xymhjpm42vipw92pr73vdgl6xs1hycac8kf2n9/bin ELISP=/1rz4g4znpzjwh1xymhjpm42vipw92pr73vdgl6xs1hycac8kf2n9/share/emacs/site-lisp LIB=/1rz4g4znpzjwh1xymhjpm42vipw92pr73vdgl6xs1hycac8kf2n9/lib/noweb MAN=/1rz4g4znpzjwh1xymhjpm42vipw92pr73vdgl6xs1hycac8kf2n9/share/man TEXINPUTS=/0wi6yxl11zryxm8g3s6iqz0karl3k4bc3zpvma0ci713wzid8ixw/tex/latex/noweb install-man
  ```
  so `make` only receives the variable `BIN` and it has the value `/1rz... ELISP=... LIB=... MAN=... TEXINPUTS=... install-man`, ouch! This certainly isn't what I expected.

  Which is how I got to my change of (on top of your change here):
  ```diff
  @@ -57,7 +57,7 @@ let noweb = stdenv.mkDerivation rec {
   
       # HACK: This is ugly, but functional.
       PATH=$out/bin:$PATH make -BC xdoc
  -    make "''${installFlags[@]} install-man"
  +    make ''${installFlags[@]} install-man
   
       ln -s "$tex" "$out/share/texmf"
     '';
  ```
  Granted, this will break if you have a space in any single element of `installFlags` :( I wonder if this is something to be changed in the way nix passes lists to derivations?

Also see #81042 

EDIT: After reading the manual more, turns out there is a bash (not nix) variable `installFlagsArray`, now updating #81042 .
