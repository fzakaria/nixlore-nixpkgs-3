From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Fix Cassandra, improve config and tests
Date: Fri, 14 Jun 2019 03:29:40 +0000
Message-ID: <59179.c501954803@nixpkgs.nixlore.dev>
In-Reply-To: <59179@nixpkgs.nixlore.dev>
References: <59179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59179#issuecomment-501954803
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The NixOS manual doesn't seem to build with this merged:
```
# nixos-rebuild switch --builders ''
building Nix...
building the system configuration...
trace: warning: Option `programs.captive-browser.package' has no description.
these derivations will be built:
  /nix/store/d9ihpqcd0d6x5dswjfkwrsiwrv1jd2gk-options-db.xml.drv
  /nix/store/33p1av88g1y974qgjbmxz3a53nsv61vp-generated-docbook.drv
  /nix/store/w7zbd8q8akfdcy47vwplpz8n63kwi61b-nixos-manual-combined.drv
  /nix/store/y8z3qqwv7ivskf4m8rzqiz6jpqrgmk1k-manual-olinkdb.drv
  /nix/store/aslfagf5y3c267g41aj2kr3c9j2z8zvm-nixos-manual-html.drv
  /nix/store/dfsssp62vf9963yqdcq9wwc5axljxki2-nixos-help.drv
  /nix/store/rjpb8pnpk4m30dwbi245fpz4bycqb9x0-nixos-manual.desktop.drv
  /nix/store/yfkra26ay0lc76j06cbypj9dmk4c677l-nixos-manpages.drv
  /nix/store/y3qm2sy4y3czpisxdfn67g8vnpn5ccjl-system-path.drv
  /nix/store/n2k8cpgsmzs61v3jhfq4g1v694q1kyjp-dbus-1.drv
  /nix/store/sr7ywq644wvzcdaqm82mha8kf6nf0rw0-unit-dbus.service.drv
  /nix/store/h9dnqlg1pbkhnwx4040cff2z3bx4ab24-user-units.drv
  /nix/store/lija5f5blhlm19clnvlr8l98zpwh4clj-unit-polkit.service.drv
  /nix/store/p7xypymw1czr1rmkiy65rd8ki2xgy4bi-unit-dbus.service.drv
  /nix/store/wqzj1ycaw5va2iy3ddsjdbxckgb01hxj-unit-systemd-fsck-.service.drv
  /nix/store/wrig2rm34mbwq3sfyz5zpzii5xq04hda-system-units.drv
  /nix/store/w31lswqzbb21hgn4hy5inyq697kd7kw8-etc.drv
  /nix/store/0n3zi29zf8k7p1l46qkxy3qn0yh69qh0-nixos-system-ra-19.09.git.412d110.drv
building '/nix/store/d9ihpqcd0d6x5dswjfkwrsiwrv1jd2gk-options-db.xml.drv'...
intermediate.xml:12476: parser error : Opening and ending tag mismatch: literal line 12471 and para
</para></nixos:option-description><para><emphasis>Type:</emphasis> null or strin
       ^
intermediate.xml:12476: parser error : Opening and ending tag mismatch: literal line 12471 and nixos:option-description
</para></nixos:option-description><para><emphasis>Type:</emphasis> null or strin
                                  ^
intermediate.xml:12480: parser error : Opening and ending tag mismatch: para line 12470 and listitem
            </filename></member></simplelist></listitem></varlistentry><varliste
                                                        ^
intermediate.xml:12480: parser error : Opening and ending tag mismatch: option-description line 12470 and varlistentry
            </filename></member></simplelist></listitem></varlistentry><varliste
                                                                       ^
intermediate.xml:60118: parser error : Opening and ending tag mismatch: listitem line 12470 and variablelist
      </filename></member></simplelist></listitem></varlistentry></variablelist>
                                                                               ^
intermediate.xml:60118: parser error : Opening and ending tag mismatch: varlistentry line 12470 and appendix
lename></member></simplelist></listitem></varlistentry></variablelist></appendix
                                                                               ^
intermediate.xml:60120: parser error : Premature end of data in tag variablelist line 3

^
intermediate.xml:60120: parser error : Premature end of data in tag appendix line 3

^
unable to parse intermediate.xml
builder for '/nix/store/d9ihpqcd0d6x5dswjfkwrsiwrv1jd2gk-options-db.xml.drv' failed with exit code 6
cannot build derivation '/nix/store/33p1av88g1y974qgjbmxz3a53nsv61vp-generated-docbook.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/w7zbd8q8akfdcy47vwplpz8n63kwi61b-nixos-manual-combined.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/yfkra26ay0lc76j06cbypj9dmk4c677l-nixos-manpages.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/aslfagf5y3c267g41aj2kr3c9j2z8zvm-nixos-manual-html.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/y3qm2sy4y3czpisxdfn67g8vnpn5ccjl-system-path.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/0n3zi29zf8k7p1l46qkxy3qn0yh69qh0-nixos-system-ra-19.09.git.412d110.drv': 1 dependencies couldn't be built
error: build of '/nix/store/0n3zi29zf8k7p1l46qkxy3qn0yh69qh0-nixos-system-ra-19.09.git.412d110.drv' failed
```
