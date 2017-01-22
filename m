From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Termite broken
Date: Sun, 22 Jan 2017 15:17:12 +0000
Message-ID: <22026.c274336839@nixpkgs.nixlore.dev>
In-Reply-To: <22026@nixpkgs.nixlore.dev>
References: <22026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22026#issuecomment-274336839
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've wasted hours trying to fix building the special vte library, you may try to continue:
```nix
{ gnome3, fetchFromGitHub, autoconf, automake, gtk_doc, gettext, libtool, gperf }:

gnome3.vte.overrideAttrs (oldAttrs: rec {
  name = "vte-ng-${version}";
  version = "0.46.1.a";

  src = fetchFromGitHub {
    owner = "thestinger";
    repo = "vte-ng";
    rev = version;
    sha256 = "125fpibid1liz50d7vbxy71pnm8b01x90xnkr4z3419b90lybr0a";
  };

  preConfigure = oldAttrs.preConfigure + "; ./autogen.sh";

  nativeBuildInputs = [ gtk_doc autoconf automake gettext libtool ];
  buildInputs = oldAttrs.buildInputs ++ [ gperf ];
})
```

This fails with:
```
  CXX      libvte_2_91_la-vteseq.lo
In file included from vteseq.cc:3413:0:
vteseq-n.gperf: In function 'const vteseq_n_struct* vteseq_n_lookup(const char*, size_t)':
vteseq-n.gperf:293:1: warning: no previous declaration for 'const vteseq_n_struct* vteseq_n_lookup(const char*, size_t)' [-Wmissing-declarations]
vteseq.cc: In function 'void (* _vte_sequence_get_handler(const char*))(VteTerminalPrivate*, GValueArray*)':
vteseq.cc:3426:42: error: call of overloaded 'vteseq_n_lookup(const char*&, int&)' is ambiguous
   seqhandler = vteseq_n_lookup (name, len);
                                          ^
vteseq.cc:3412:1: note: candidate: const vteseq_n_struct* vteseq_n_lookup(const char*, unsigned int)
 vteseq_n_lookup (register const char *str, register unsigned int len);
 ^
In file included from vteseq.cc:3413:0:
vteseq-n.gperf:293:1: note: candidate: const vteseq_n_struct* vteseq_n_lookup(const char*, size_t)
vteseq.cc: At global scope:
vteseq.cc:3412:1: warning: 'const vteseq_n_struct* vteseq_n_lookup(const char*, unsigned int)' declared 'static' but never defined [-Wunused-function]
 vteseq_n_lookup (register const char *str, register unsigned int len);
 ^
make[3]: *** [Makefile:1759: libvte_2_91_la-vteseq.lo] Error 1
make[3]: Leaving directory '/tmp/nix-build-vte-ng-0.46.1.a.drv-0/vte-ng-0.46.1.a-src/src'
make[2]: *** [Makefile:1200: all] Error 2
make[2]: Leaving directory '/tmp/nix-build-vte-ng-0.46.1.a.drv-0/vte-ng-0.46.1.a-src/src'
make[1]: *** [Makefile:570: all-recursive] Error 1
make[1]: Leaving directory '/tmp/nix-build-vte-ng-0.46.1.a.drv-0/vte-ng-0.46.1.a-src'
make: *** [Makefile:477: all] Error 2

builder for ‘/nix/store/9r5gy12hazhklxi4l7gzwvr09ad25sa0-vte-ng-0.46.1.a.drv’ failed with exit code 2
```

I don't see marking one package broken preferable to keeping the whole gnome-3.20 in tree, sadly. Please open a pull request if you manage to succeed, but I don't see myself wasting more time on this otherwise soon.
