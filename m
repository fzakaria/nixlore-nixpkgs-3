From: "chreekat" <chreekat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: urxvt generating many collisions
Date: Mon, 25 Mar 2019 19:50:22 +0000
Message-ID: <58288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58288
X-GitHub-Login: chreekat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I see many urxvtd collisions when running nixos-upgrade. Here is a snippet:

```
collision between `/nix/store/636nczz3s6jy80gq9z43cklf74kdliq7-rxvt-unicode-with-perl-with-unicode3-with-plugins-9.22/bin/urxvtd' and `/nix/store/w2rr543x2drc6m9h55d0s07pmk2mclmd-rxvt-unicode-with-perl-with-unicode3-9.22/bin/urxvtd'
collision between `/nix/store/636nczz3s6jy80gq9z43cklf74kdliq7-rxvt-unicode-with-perl-with-unicode3-with-plugins-9.22/bin/urxvtc' and `/nix/store/w2rr543x2drc6m9h55d0s07pmk2mclmd-rxvt-unicode-with-perl-with-unicode3-9.22/bin/urxvtc'
collision between `/nix/store/636nczz3s6jy80gq9z43cklf74kdliq7-rxvt-unicode-with-perl-with-unicode3-with-plugins-9.22/bin/urxvt' and `/nix/store/w2rr543x2drc6m9h55d0s07pmk2mclmd-rxvt-unicode-with-perl-with-unicode3-9.22/bin/urxvt'
collision between `/nix/store/636nczz3s6jy80gq9z43cklf74kdliq7-rxvt-unicode-with-perl-with-unicode3-with-plugins-9.22/share/applications/rxvt-unicode.desktop' and `/nix/store/w2rr543x2drc6m9h55d0s07pmk2mclmd-rxvt-unicode-with-perl-with-unicode3-9.22/share/applications/rxvt-unicode.desktop'
collision between `/nix/store/636nczz3s6jy80gq9z43cklf74kdliq7-rxvt-unicode-with-perl-with-unicode3-with-plugins-9.22/share/man/man3/urxvtperl.3.gz' and `/nix/store/w2rr543x2drc6m9h55d0s07pmk2mclmd-rxvt-unicode-with-perl-with-unicode3-9.22/share/man/man3/urxvtperl.3.gz'
collision between `/nix/store/636nczz3s6jy80gq9z43cklf74kdliq7-rxvt-unicode-with-perl-with-unicode3-with-plugins-9.22/share/man/man1/urxvt-searchable-scrollback.1.gz' and `/nix/store/w2rr543x2drc6m9h55d0s07pmk2mclmd-rxvt-unicode-with-perl-with-unicode3-9.22/share/man/man1/urxvt-searchable-scrollback.1.gz'
collision between `/nix/store/636nczz3s6jy80gq9z43cklf74kdliq7-rxvt-unicode-with-perl-with-unicode3-with-plugins-9.22/share/man/man1/urxvt-remote-clipboard.1.gz' and `/nix/store/w2rr543x2drc6m9h55d0s07pmk2mclmd-rxvt-unicode-with-perl-with-unicode3-9.22/share/man/man1/urxvt-remote-clipboard.1.gz'
collision between `/nix/store/636nczz3s6jy80gq9z43cklf74kdliq7-rxvt-unicode-with-perl-with-unicode3-with-plugins-9.22/share/man/man1/urxvt-extensions.1.gz' and `/nix/store/w2rr543x2drc6m9h55d0s07pmk2mclmd-rxvt-unicode-with-perl-with-unicode3-9.22/share/man/man1/urxvt-extensions.1.gz'
collision between `/nix/store/636nczz3s6jy80gq9z43cklf74kdliq7-rxvt-unicode-with-perl-with-unicode3-with-plugins-9.22/share/man/man1/urxvt-selection-popup.1.gz' and `/nix/store/w2rr543x2drc6m9h55d0s07pmk2mclmd-rxvt-unicode-with-perl-with-unicode3-9.22/share/man/man1/urxvt-selection-popup.1.gz'
collision between `/nix/store/636nczz3s6jy80gq9z43cklf74kdliq7-rxvt-unicode-with-perl-with-unicode3-with-plugins-9.22/share/man/man1/urxvt-bell-command.1.gz' and `/nix/store/w2rr543x2drc6m9h55d0s07pmk2mclmd-rxvt-unicode-with-perl-with-unicode3-9.22/share/man/man1/urxvt-bell-command.1.gz'
```

Here's an attempt to make one of those readable:

```patch
 collision between
+…rxvt-unicode-with-perl-with-unicode3-with-plugins-9.22/bin/urxvtd
-…rxvt-unicode-with-perl-with-unicode3-9.22/bin/urxvtd
```
### Steps to reproduce

I have enabled `services.urxvtd` in [system-common.nix](https://github.com/chreekat/dotfiles/blob/master/nixos/system-common.nix#L199), which is imported into my [configuration.nix](https://github.com/chreekat/dotfiles/blob/master/nixos/configuration-fuzzbomb.nix#L9). I don't mention urxvt anywhere else in my configs.

I regularly see these collisions when I run nixos-rebuild.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.107, NixOS, 18.09.2375.680f9d7ea90 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-18.09.2375.680f9d7ea90"`
 - channels(b): `"unstable-19.03pre170194.2a81eceeba6"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/58288
