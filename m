From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph: 12.2.7 -> 14.2.1
Date: Wed, 04 Sep 2019 17:24:30 +0000
Message-ID: <65470.c528001393@nixpkgs.nixlore.dev>
In-Reply-To: <65470@nixpkgs.nixlore.dev>
References: <65470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65470#issuecomment-528001393
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@srhb this broke the manual in master
```
# nixos-rebuild switch --builders '' --keep-going
building Nix...
building the system configuration...
these derivations will be built:
  /nix/store/0b7w7s7x56imv25spsb8kf1xxsg2s7z5-nixos-manual-combined.drv
  /nix/store/cxdad32g4iayp0syaph0bdr13dy8z57p-manual-olinkdb.drv
  /nix/store/xdr72sjjz5p875g4rljlakidn660ag9r-nixos-manual-html.drv
  /nix/store/lyfajhgsp5b1sglx3cnk3wd9xyb53rnf-nixos-help.drv
  /nix/store/r3wmc21fcpaj4pwic2w45499119y7kkl-nixos-manpages.drv
  /nix/store/xah07113shrf245qs98xv1zqy0j0lbpd-nixos-manual.desktop.drv
  /nix/store/kf2474dr1jflnm32i6yj4yb3v32r5385-system-path.drv
  /nix/store/07q8i3gf2i25sbc0z7jiyf7wii0h7kw0-dbus-1.drv
  /nix/store/8l60l5h40q097qkzd0ladiklnnwvrzdx-unit-dbus.service.drv
  /nix/store/a4mpj2mg91b46knp82ps60ls7cqppg7z-unit-systemd-fsck-.service.drv
  /nix/store/lz1frqf79f2gn4n9vxj6dmy0njzbklj3-unit-polkit.service.drv
  /nix/store/s0zql3ii9plkijlsb23fav9c1lz3ihg9-unit-accounts-daemon.service.drv
  /nix/store/08vh2g65vd444kw9qfdgcrhs2nk56mf9-system-units.drv
  /nix/store/r82h49yag17rmm45b39nwx2pbkx23mfa-unit-dbus.service.drv
  /nix/store/65hhbjxn75k4g4rkhhiix0d24763dxsp-user-units.drv
  /nix/store/r9h4r11y5vrgwj2dcwkw35i82wh2cz3g-etc.drv
  /nix/store/y48lplsama5qb5hmn0ihavp0m87xfdg6-nixos-system-ra-19.09.git.76d3b14.drv
building '/nix/store/0b7w7s7x56imv25spsb8kf1xxsg2s7z5-nixos-manual-combined.drv'...

manual-combined.xml:73339: element listitem: Relax-NG validity error : Did not expect element text there
 73335       </para>
 73336     </listitem>
 73337     <listitem>
 73338       Ceph has been upgraded to v14.2.1.
 73339       See the <link xlink:href="https://ceph.com/releases/v14-2-0-nautilus-released/">release notes</link> for details.
 73340       The mgr dashboard as well as osds backed by loop-devices is no longer explicitly supported by the package and module.
 73341       Note: There's been some issues with python-cherrypy, which is used by the dashboard

manual-combined.xml:72647: element section: Relax-NG validity error : Did not expect element section there
 72643    This section lists the release notes for each stable version of NixOS and
 72644    current unstable revision.
 72645   </para>
 72646   <section xmlns="http://docbook.org/ns/docbook" xmlns:xlink="http://www.w3.org/1999/xlink" xmlns:xi="http://www.w3.org/2001/XInclude" version="5.0" xml:id="sec-release-19.09">
 72647   <title>Release 19.09 (&#x201C;Loris&#x201D;, 2019/09/??)</title>
 72648
 72649   <section xmlns="http://docbook.org/ns/docbook" xmlns:xlink="http://www.w3.org/1999/xlink" xmlns:xi="http://www.w3.org/2001/XInclude" version="5.0" xml:id="sec-release-19.09-highlights">

manual-combined.xml:72647: element section: Relax-NG validity error : Element appendix has extra content: section
 72643    This section lists the release notes for each stable version of NixOS and
 72644    current unstable revision.
 72645   </para>
 72646   <section xmlns="http://docbook.org/ns/docbook" xmlns:xlink="http://www.w3.org/1999/xlink" xmlns:xi="http://www.w3.org/2001/XInclude" version="5.0" xml:id="sec-release-19.09">
 72647   <title>Release 19.09 (&#x201C;Loris&#x201D;, 2019/09/??)</title>
 72648
 72649   <section xmlns="http://docbook.org/ns/docbook" xmlns:xlink="http://www.w3.org/1999/xlink" xmlns:xi="http://www.w3.org/2001/XInclude" version="5.0" xml:id="sec-release-19.09-highlights">

manual-combined.xml:3: element info: Relax-NG validity error : Element book has extra content: info
     1  <?xml version="1.0"?>
     2  <book xmlns="http://docbook.org/ns/docbook" xmlns:xlink="http://www.w3.org/1999/xlink" xmlns:xi="http://www.w3.org/2001/XInclude" version="5.0" xml:id="book-nixos-manual">
     3   <info>
     4    <title>NixOS Manual</title>
     5    <subtitle>Version 19.09
     6    </subtitle>
     7   </info>

manual-combined.xml fails to validate
builder for '/nix/store/0b7w7s7x56imv25spsb8kf1xxsg2s7z5-nixos-manual-combined.drv' failed with exit code 3
cannot build derivation '/nix/store/cxdad32g4iayp0syaph0bdr13dy8z57p-manual-olinkdb.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/r3wmc21fcpaj4pwic2w45499119y7kkl-nixos-manpages.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/xdr72sjjz5p875g4rljlakidn660ag9r-nixos-manual-html.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/lyfajhgsp5b1sglx3cnk3wd9xyb53rnf-nixos-help.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/xah07113shrf245qs98xv1zqy0j0lbpd-nixos-manual.desktop.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/kf2474dr1jflnm32i6yj4yb3v32r5385-system-path.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/07q8i3gf2i25sbc0z7jiyf7wii0h7kw0-dbus-1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/s0zql3ii9plkijlsb23fav9c1lz3ihg9-unit-accounts-daemon.service.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/lz1frqf79f2gn4n9vxj6dmy0njzbklj3-unit-polkit.service.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/a4mpj2mg91b46knp82ps60ls7cqppg7z-unit-systemd-fsck-.service.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/8l60l5h40q097qkzd0ladiklnnwvrzdx-unit-dbus.service.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/r82h49yag17rmm45b39nwx2pbkx23mfa-unit-dbus.service.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/08vh2g65vd444kw9qfdgcrhs2nk56mf9-system-units.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/65hhbjxn75k4g4rkhhiix0d24763dxsp-user-units.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/r9h4r11y5vrgwj2dcwkw35i82wh2cz3g-etc.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/y48lplsama5qb5hmn0ihavp0m87xfdg6-nixos-system-ra-19.09.git.76d3b14.drv': 2 dependencies couldn't be built
error: build of '/nix/store/y48lplsama5qb5hmn0ihavp0m87xfdg6-nixos-system-ra-19.09.git.76d3b14.drv' failed
```
