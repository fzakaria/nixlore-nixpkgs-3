From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Problem with seq package for Emacs 25 pre
Date: Wed, 27 Jul 2016 13:35:36 +0000
Message-ID: <17299.c235586541@nixpkgs.nixlore.dev>
In-Reply-To: <17299@nixpkgs.nixlore.dev>
References: <17299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17299#issuecomment-235586541
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please note that [`emacs-packages.nix`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/emacs-packages.nix#L1472) defines `seq` of version 1.11:

``` nix
{
seq = melpaBuild rec {
    pname = "seq";
    version = "1.11";
    src = fetchFromGitHub {
      owner  = "NicolasPetton";
      repo   = "${pname}.el";
      rev    = version;
      sha256 = "18ydaz2y5n7h4wr0dx2k9qbxl0mc50qfwk52ma4amk8nmm1bjwgc";
    };
    meta = {
      description = "Sequence manipulation library for Emacs";
      license = gpl3Plus; # probably
    };
};
}
```

If I remove this block, Emacs now seems to work ok, but still with an old `seq` version:

``` shellCommands
$ ./result/bin/emacs --batch --eval "(princ load-path)" 2>/dev/null | tr ' ' '\n' | grep seq
/nix/store/8d8bhnl3ljd07g4m7l23aigykr2nn5b6-emacs-packages-deps/share/emacs/site-lisp/elpa/seq-2.15
/nix/store/8d8bhnl3ljd07g4m7l23aigykr2nn5b6-emacs-packages-deps/share/emacs/site-lisp/elpa/seq-2.15/tests
```

This is `seq` version 2.15 whereas Emacs comes with version 2.3.
