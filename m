From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Graphical ISOs and OVAs are too large
Date: Wed, 26 Sep 2018 19:34:55 +0000
Message-ID: <47292.c424842441@nixpkgs.nixlore.dev>
In-Reply-To: <47292@nixpkgs.nixlore.dev>
References: <47292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47292#issuecomment-424842441
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Two more possible optimizations:

- I am seeing two copies of Nixpkgs in the images:

```
142M    94k9ygl28nmfixlkbsnf37fdrzbz9gwp-nixos-19.03pre153635.9bfd864c592
142M    d9agl1376dd99wr3c8mi791nnrvm6l9i-nixos-19.03pre153635.9bfd864c592
```


We should only need one.
- Some headers are getting pulled in incorrectly like gtk-dev:

```
$ nix why-depends /run/current-system /nix/store/f6raam3phafpy23l3gak2mvk8gpvbky3-gtk+3-3.22.30-dev
/nix/store/wr9lf4v5p4rm8wjn56k5ab5jyykfnqwl-nixos-system-nixos-19.03pre153635.9bfd864c592
╚═══activate: …/kcheckpass.echo -n "/nix/store/gdfndzkmz221lnhfkfa1z7c2mdr0yqc7-plasma-workspace-5.13.5-bin/lib…
    => /nix/store/gdfndzkmz221lnhfkfa1z7c2mdr0yqc7-plasma-workspace-5.13.5-bin
    ╚═══nix-support/propagated-user-env-packages: …kr7-kholidays-5.50.0 /nix/store/daxbb8q8khn1n7x1z58i0ivwjyv2giav-qtgraphicaleffects-5.11.1 /nix/…
        => /nix/store/daxbb8q8khn1n7x1z58i0ivwjyv2giav-qtgraphicaleffects-5.11.1
        ╚═══nix-support/propagated-build-inputs: …/nix/store/0xpd1a07sr37wjwbk28j70a23v3pn0r3-qtdeclarative-5.11.1-dev …
            => /nix/store/0xpd1a07sr37wjwbk28j70a23v3pn0r3-qtdeclarative-5.11.1-dev
            ╚═══nix-support/propagated-build-inputs: …/nix/store/rrrkknw8v4xq02wkc20brwdc2jrxm8hl-qtbase-5.11.1-dev /nix/store/2r…
                => /nix/store/rrrkknw8v4xq02wkc20brwdc2jrxm8hl-qtbase-5.11.1-dev
                ╚═══mkspecs/modules/qt_lib_widgets_private.pri: ….QMAKE_INCDIR_GTK3 = /nix/store/f6raam3phafpy23l3gak2mvk8gpvbky3-gtk+3-3.22.30-dev/include/>
                    => /nix/store/f6raam3phafpy23l3gak2mvk8gpvbky3-gtk+3-3.22.30-dev
```
