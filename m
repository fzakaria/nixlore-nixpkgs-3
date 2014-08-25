From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Polkit build failed with systemd-216
Date: Mon, 25 Aug 2014 01:27:58 +0000
Message-ID: <3775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3775
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra this one fails:

```
make[3]: Entering directory `/tmp/nix-build-polkit-0.112.drv-0/polkit-0.112/docs/man'
building polkit.8
/nix/store/r40dkmjvckcjykilsbxwblqdb3nsdw52-libxslt-1.1.28/bin/xsltproc -nonet --stringparam man.base.url.for.relative.links /nix/store/hz2sxqadj962vc5p4rb1z33mn4lxl7lr-polkit-0.112/share/gtk-doc/html/polkit-1/ --xinclude http://docbook.sourceforge.net/release/xsl/current/manpages/docbook.xsl polkit.xml
I/O error : Attempt to load network entity http://docbook.sourceforge.net/release/xsl/current/manpages/docbook.xsl
warning: failed to load external entity "http://docbook.sourceforge.net/release/xsl/current/manpages/docbook.xsl"
cannot parse http://docbook.sourceforge.net/release/xsl/current/manpages/docbook.xsl
make[3]: *** [polkit.8] Error 4
make[3]: Leaving directory `/tmp/nix-build-polkit-0.112.drv-0/polkit-0.112/docs/man'
make[2]: *** [all-recursive] Error 1
make[2]: Leaving directory `/tmp/nix-build-polkit-0.112.drv-0/polkit-0.112/docs'
make[1]: *** [all-recursive] Error 1
make[1]: Leaving directory `/tmp/nix-build-polkit-0.112.drv-0/polkit-0.112'
make: *** [all] Error 2
builder for `/nix/store/grj1fva5wcsbpfzkx749amn93w3wf2qm-polkit-0.112.drv' failed with exit code 2
cannot build derivation `/nix/store/zfzpk2a20kbhgdak9m1bz0znm4nykkav-nixos-14.10pre-git.drv': 1 dependencies couldn't be built
cannot build derivation `/nix/store/gxak7d92gkwm0lgzvaiwffsax2b0qj5y-tarball.drv': 1 dependencies couldn't be built
killing process 3359
error: build of `/nix/store/gxak7d92gkwm0lgzvaiwffsax2b0qj5y-tarball.drv' failed
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/3775
