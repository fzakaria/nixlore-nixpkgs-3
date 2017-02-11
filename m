From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Python: get rid of `--prefix PYTHONPATH`
Date: Sat, 11 Feb 2017 23:36:21 +0000
Message-ID: <22688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22688
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Until recently we've been using `--prefix PYTHONPATH` in our wrappers. That wasn't such a good idea.
We still use it in some of our wrappers:
```
$ git grep "\--prefix PYTHONPATH" | wc -l
88
```
Let's get rid of all occurrences. Often the preferred solution is `python.withPackages`. Otherwise, use `--set PYTHONPATH`.

```
$ git grep "\--prefix PYTHONPATH"
nixos/modules/virtualisation/azure-agent.nix:          --prefix PYTHONPATH : $PYTHONPATH \
pkgs/applications/audio/MMA/default.nix:           --prefix PYTHONPATH : $PYTHONPATH
pkgs/applications/audio/ingen/default.nix:        --prefix PYTHONPATH : $out/lib/python${python.majorVersion}/site-packages:$PYTHONPATH
pkgs/applications/audio/linuxband/default.nix:      --prefix PYTHONPATH : $PYTHONPATH
pkgs/applications/audio/morituri/default.nix:      --prefix PYTHONPATH : "$PYTHONPATH" \
pkgs/applications/editors/sigil/default.nix:       --prefix PYTHONPATH : $PYTHONPATH:$(toPythonPath ${python3Packages.lxml})
pkgs/applications/gis/qgis/default.nix:      --prefix PYTHONPATH : $PYTHONPATH \
pkgs/applications/graphics/freecad/default.nix:    wrapProgram $out/bin/FreeCAD --prefix PYTHONPATH : $PYTHONPATH \
pkgs/applications/graphics/gimp/2.8.nix:      --prefix PYTHONPATH : "$PYTHONPATH" \
pkgs/applications/graphics/mypaint/default.nix:      --prefix PYTHONPATH : $PYTHONPATH \
pkgs/applications/misc/calibre/default.nix:      wrapProgram $a --prefix PYTHONPATH : $PYTHONPATH \
pkgs/applications/misc/cherrytree/default.nix:            --prefix PYTHONPATH : "$(toPythonPath $out):$PYTHONPATH"
pkgs/applications/misc/chirp/default.nix:        --prefix PYTHONPATH : $PYTHONPATH:$(toPythonPath "$out")
pkgs/applications/misc/gnuradio/default.nix:            --prefix PYTHONPATH : $PYTHONPATH:$(toPythonPath "$out") \
pkgs/applications/misc/gnuradio/wrapper.nix:            --prefix PYTHONPATH : ${stdenv.lib.concatStringsSep ":"
pkgs/applications/misc/guake/default.nix:        --prefix PYTHONPATH : "$out/${python.sitePackages}:${pyPath}:$PYTHONPATH"
pkgs/applications/misc/metamorphose2/default.nix:      --prefix PYTHONPATH : $PYTHONPATH:$(toPythonPath "$out") \
pkgs/applications/misc/playonlinux/default.nix:      --prefix PYTHONPATH : $PYTHONPATH:$(toPythonPath "$out") \
pkgs/applications/misc/redshift/default.nix:      --prefix PYTHONPATH : "$PYTHONPATH" \
pkgs/applications/misc/solaar/default.nix:      --prefix PYTHONPATH : "$PYTHONPATH" \
pkgs/applications/misc/solaar/default.nix:      --prefix PYTHONPATH : "$PYTHONPATH" \
pkgs/applications/networking/browsers/uzbl/default.nix:        --prefix PYTHONPATH : "$PYTHONPATH" \
pkgs/applications/networking/cluster/mesos/default.nix:        --prefix PYTHONPATH ":" "$out/lib/${python.libPrefix}/site-packages"
pkgs/applications/networking/instant-messengers/pybitmessage/default.nix:      --prefix PYTHONPATH : "$(toPythonPath $out):$PYTHONPATH"
pkgs/applications/networking/instant-messengers/salut-a-toi/default.nix:        wrapProgram "$i" --prefix PYTHONPATH : "$PYTHONPATH:$out/${python.sitePackages}"
pkgs/applications/networking/irc/weechat/default.nix:      --prefix PYTHONPATH : "$PYTHONPATH" \
pkgs/applications/networking/irc/weechat/default.nix:      --prefix PYTHONPATH : "$NIX_PYTHONPATH"
pkgs/applications/networking/mailreaders/mailnag/default.nix:        --prefix PYTHONPATH : "$PYTHONPATH"
pkgs/applications/networking/newsreaders/liferea/default.nix:        --prefix PYTHONPATH : "$(toPythonPath $out):$(toPythonPath ${pygobject3})" \
pkgs/applications/networking/sync/backintime/common.nix:      --prefix PYTHONPATH : "$PYTHONPATH" \
pkgs/applications/networking/sync/backintime/qt4.nix:        --prefix PYTHONPATH : "${backintime-common}/share/backintime/common:$PYTHONPATH" \
pkgs/applications/office/impressive/default.nix:         --prefix PYTHONPATH ":" \
pkgs/applications/version-management/diffuse/default.nix:    wrapProgram "$out/bin/diffuse" --prefix PYTHONPATH : $PYTHONPATH:${pygtk}/lib/${python.libPrefix}/site-packages/gtk-2.0
pkgs/applications/version-management/git-and-tools/fast-export/default.nix:        --prefix PYTHONPATH : "$(echo ${mercurial}/lib/python*/site-packages):$(echo ${mercurial.python}/lib/python*/site-packages)${stdenv.lib.concatMapStrings (x: ":$(echo ${x}/lib/python*/site-packages)") mercurial.pythonPackages or []}" \
pkgs/applications/version-management/git-and-tools/git-bz/default.nix:      --prefix PYTHONPATH : "$(toPythonPath "${pythonPackages.pycrypto}")" \
pkgs/applications/version-management/git-and-tools/git-bz/default.nix:      --prefix PYTHONPATH : "$(toPythonPath "${pythonPackages.pysqlite}")"
pkgs/applications/version-management/git-and-tools/git-remote-hg/default.nix:      --prefix PYTHONPATH : "$(echo ${mercurial}/lib/python*/site-packages):$(echo ${mercurial.python}/lib/python*/site-packages)${stdenv.lib.concatMapStrings (x: ":$(echo ${x}/lib/python*/site-packages)") mercurial.pythonPackages or []}"
pkgs/applications/version-management/reposurgeon/default.nix:          --prefix PYTHONPATH : "${pythonpath}"
pkgs/applications/video/mkcast/default.nix:      --prefix PYTHONPATH : "$PYTHONPATH"
pkgs/applications/video/mpv/default.nix:      --prefix PYTHONPATH : "$(toPythonPath ${vapoursynth}):$PYTHONPATH"
pkgs/applications/video/openshot-qt/default.nix:      --prefix PYTHONPATH : "$(toPythonPath $out):$(toPythonPath ${libopenshot}):$(toPythonPath ${python3Packages.pyqt5}):$(toPythonPath ${python3Packages.sip}):$(toPythonPath ${python3Packages.httplib2}):$(toPythonPath ${python3Packages.pyzmq}):$PYTHONPATH"
pkgs/applications/window-managers/compiz/default.nix:      --prefix PYTHONPATH : "$PYTHONPATH" \
pkgs/applications/window-managers/compiz/default.nix:      --prefix PYTHONPATH : "$out/lib/${python.libPrefix}/site-packages"
pkgs/applications/window-managers/i3/pystatus.nix:      --prefix PYTHONPATH : "$PYTHONPATH" \
pkgs/desktops/gnome-3/3.22/core/gnome-shell/default.nix:      --prefix PYTHONPATH : "${python3Packages.pygobject3}/${python3Packages.python.sitePackages}:$PYTHONPATH"
pkgs/development/python-modules/bootstrapped-pip/default.nix:      wrapProgram $f --prefix PYTHONPATH ":" $out/${python.sitePackages}/
pkgs/development/python-modules/pyqt/4.x.nix:      wrapProgram $i --prefix PYTHONPATH : "$PYTHONPATH"
pkgs/development/python-modules/pyqt/5.x.nix:      wrapProgram $i --prefix PYTHONPATH : "$PYTHONPATH"
pkgs/development/python-modules/pyxml/default.nix:      wrapProgram "$i" --prefix PYTHONPATH :  \
pkgs/development/tools/misc/global/default.nix:      --prefix PYTHONPATH : "$(toPythonPath ${pythonPackages.pygments})"
pkgs/development/tools/misc/global/default.nix:      --prefix PYTHONPATH : "$(toPythonPath ${pythonPackages.pygments})"
pkgs/development/tools/pypi2nix/default.nix:    wrapProgram $out/bin/pypi2nix --prefix PYTHONPATH : "$PYTHONPATH"
pkgs/misc/gnuk/generic.nix:    wrapProgram $out/bin/stlinkv2 --prefix PYTHONPATH : "$PYTHONPATH"
pkgs/misc/solfege/default.nix:          --prefix PYTHONPATH ':' "$PYTHONPATH" \
pkgs/os-specific/linux/apparmor/default.nix:        wrapProgram $out/bin/$prog --prefix PYTHONPATH : "$out/lib/${pythonPackages.python.libPrefix}/site-packages:$PYTHONPATH"
pkgs/os-specific/linux/bcc/default.nix:        --prefix PYTHONPATH : $out/lib/python2.7/site-packages \
pkgs/os-specific/linux/bcc/default.nix:        --prefix PYTHONPATH : :${pythonPackages.netaddr}/lib/${python.libPrefix}/site-packages
pkgs/os-specific/linux/bluez/default.nix:      wrapProgram $out/bin/bluez-$a --prefix PYTHONPATH : ${pythonpath}
pkgs/os-specific/linux/ffado/default.nix:    wrapProgram $out/bin/ffado-mixer --prefix PYTHONPATH : \
pkgs/os-specific/linux/ffado/default.nix:    wrapProgram $out/bin/ffado-diag --prefix PYTHONPATH : \
pkgs/os-specific/linux/openvswitch/default.nix:      --prefix PYTHONPATH : "$out/share/openvswitch/python"
pkgs/os-specific/linux/pam_usb/default.nix:        --prefix PYTHONPATH : "$(toPythonPath ${dbus-python})"
pkgs/tools/admin/certbot/default.nix:      wrapProgram "$i" --prefix PYTHONPATH : "$PYTHONPATH" \
pkgs/tools/admin/google-cloud-sdk/default.nix:            --prefix PYTHONPATH : "$(toPythonPath ${cffi}):$(toPythonPath ${cryptography}):$(toPythonPath ${pyopenssl}):$(toPythonPath ${crcmod})"
pkgs/tools/backup/bup/default.nix:      --prefix PYTHONPATH : ${concatStringsSep ":" (map (x: "$(toPythonPath ${x})")
pkgs/tools/filesystems/ceph/generic.nix:    + " --prefix PYTHONPATH : \"$(toPythonPath ${python2Packages.flask})\""
pkgs/tools/graphics/pdfread/default.nix:    wrapProgram $out/bin/pdfread.py --prefix PYTHONPATH : $PYTHONPATH:${pillow}/$LIBSUFFIX/PIL:$PYDIR \
pkgs/tools/inputmethods/ibus/default.nix:        --prefix PYTHONPATH : "$PYTHONPATH" \
pkgs/tools/inputmethods/ibus/wrapper.nix:          --prefix PYTHONPATH : "$PYTHONPATH" \
pkgs/tools/inputmethods/ibus/wrapper.nix:          --prefix PYTHONPATH : "$PYTHONPATH" \
pkgs/tools/misc/debian-devscripts/default.nix:        --prefix PYTHONPATH : "$out/lib/python3.4/site-packages"
pkgs/tools/misc/svtplay-dl/default.nix:      --prefix PYTHONPATH : "$PYTHONPATH"
pkgs/tools/misc/venus/default.nix:        --prefix PYTHONPATH : $PYTHONPATH:${pythonPackages.lxml}/lib/${python.libPrefix}/site-packages:${pythonPackages.genshi}/lib/${python.libPrefix}/site-packages
pkgs/tools/networking/asynk/default.nix:      --prefix PYTHONPATH : "$PYTHONPATH"
pkgs/tools/networking/carddav-util/default.nix:      --prefix PYTHONPATH : "$PYTHONPATH:$(toPythonPath $out)" \
pkgs/tools/networking/connman-notify/default.nix:    wrapProgram $out/bin/connman-notify --prefix PYTHONPATH : "$PYTHONPATH"
pkgs/tools/networking/dd-agent/default.nix:      --prefix PYTHONPATH : $PYTHONPATH
pkgs/tools/networking/dd-agent/default.nix:      --prefix PYTHONPATH : $PYTHONPATH
pkgs/tools/networking/dd-agent/default.nix:      --prefix PYTHONPATH : $PYTHONPATH
pkgs/tools/networking/dd-agent/default.nix:      --prefix PYTHONPATH : $PYTHONPATH
pkgs/tools/security/nmap/default.nix:      wrapProgram $out/bin/ndiff --prefix PYTHONPATH : "$(toPythonPath $out)" --prefix PYTHONPATH : "$PYTHONPATH"
pkgs/tools/security/nmap/default.nix:      wrapProgram $out/bin/zenmap --prefix PYTHONPATH : "$(toPythonPath $out)" --prefix PYTHONPATH : "$PYTHONPATH" --prefix PYTHONPATH : $(toPythonPath $pygtk)/gtk-2.0 --prefix PYTHONPATH : $(toPythonPath $pygobject)/gtk-2.0 --prefix PYTHONPATH : $(toPythonPath $pycairo)/gtk-2.0
pkgs/tools/security/tor/tor-arm.nix:      --prefix PYTHONPATH : "$(toPythonPath $out):$out/libexec:$PYTHONPATH" \
pkgs/tools/system/bootchart/default.nix:      --prefix PYTHONPATH : "$PYTHONPATH:$(toPythonPath $out)"
pkgs/top-level/python-packages.nix:        wrapProgram "$prog" --prefix PYTHONPATH : "$PYTHONPATH" \
pkgs/top-level/python-packages.nix:          --prefix PYTHONPATH : "$PYTHONPATH"
pkgs/top-level/python-packages.nix:        --prefix PYTHONPATH : "${self.pygobject3}/lib/python2.7/site-packages:$PYTHONPATH"
pkgs/top-level/python-packages.nix:        --prefix PYTHONPATH : "$PYTHONPATH"
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/22688
