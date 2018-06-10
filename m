From: "laMudri" <laMudri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: abcde missing Perl dependencies
Date: Sun, 10 Jun 2018 11:30:07 +0000
Message-ID: <41789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41789
X-GitHub-Login: laMudri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

MusicBrainz-based metadata collection does not work in abcde. The problem is that the Perl modules cannot be found. Full error message:

```
Can't locate WebService/MusicBrainz/Release.pm in @INC (you may need to install the WebService::MusicBrainz::Release module) (@INC contains: /home/james/.opam/system/lib/perl5 /home/james/.opam/system/lib/perl5 /home/james/.nix-profile/lib/perl5/site_perl/5.24.3/x86_64-linux-thread-multi /home/james/.nix-profile/lib/perl5/site_perl/5.24.3 /home/james/.nix-profile/lib/perl5/site_perl /nix/var/nix/profiles/default/lib/perl5/site_perl /run/current-system/sw/lib/perl5/site_perl/5.24.3/x86_64-linux-thread-multi /run/current-system/sw/lib/perl5/site_perl/5.24.3 /run/current-system/sw/lib/perl5/site_perl /etc/profiles/per-user/james/lib/perl5/site_perl /nix/store/cxdmh98g0lvl1dyq304c1lq7f90dh01f-perl-5.24.3/lib/perl5/site_perl/5.24.3/x86_64-linux-thread-multi /nix/store/cxdmh98g0lvl1dyq304c1lq7f90dh01f-perl-5.24.3/lib/perl5/site_perl/5.24.3 /nix/store/cxdmh98g0lvl1dyq304c1lq7f90dh01f-perl-5.24.3/lib/perl5/site_perl /nix/store/414c03w4wd2d8d1l7yjilyfsw7qdih0p-perl-WebService-MusicBrainz-1.0.4/lib/perl5/site_perl/5.24.3/x86_64-linux-thread-multi /nix/store/414c03w4wd2d8d1l7yjilyfsw7qdih0p-perl-WebService-MusicBrainz-1.0.4/lib/perl5/site_perl/5.24.3 /nix/store/414c03w4wd2d8d1l7yjilyfsw7qdih0p-perl-WebService-MusicBrainz-1.0.4/lib/perl5/site_perl /nix/store/3xdsflxwx6nh2fwfx5i6lc3lk9j2764i-perl-Mojolicious-7.71/lib/perl5/site_perl/5.24.3/x86_64-linux-thread-multi /nix/store/3xdsflxwx6nh2fwfx5i6lc3lk9j2764i-perl-Mojolicious-7.71/lib/perl5/site_perl/5.24.3 /nix/store/3xdsflxwx6nh2fwfx5i6lc3lk9j2764i-perl-Mojolicious-7.71/lib/perl5/site_perl /nix/store/yy0flplqglhqyds717wa3vsfm0azp1sq-perl-MusicBrainz-DiscID-0.03/lib/perl5/site_perl/5.24.3/x86_64-linux-thread-multi /nix/store/yy0flplqglhqyds717wa3vsfm0azp1sq-perl-MusicBrainz-DiscID-0.03/lib/perl5/site_perl/5.24.3 /nix/store/yy0flplqglhqyds717wa3vsfm0azp1sq-perl-MusicBrainz-DiscID-0.03/lib/perl5/site_perl /nix/store/cxdmh98g0lvl1dyq304c1lq7f90dh01f-perl-5.24.3/lib/perl5/site_perl/5.24.3/x86_64-linux-thread-multi /nix/store/cxdmh98g0lvl1dyq304c1lq7f90dh01f-perl-5.24.3/lib/perl5/site_perl/5.24.3 /nix/store/cxdmh98g0lvl1dyq304c1lq7f90dh01f-perl-5.24.3/lib/perl5/site_perl /nix/store/414c03w4wd2d8d1l7yjilyfsw7qdih0p-perl-WebService-MusicBrainz-1.0.4/lib/perl5/site_perl/5.24.3/x86_64-linux-thread-multi /nix/store/414c03w4wd2d8d1l7yjilyfsw7qdih0p-perl-WebService-MusicBrainz-1.0.4/lib/perl5/site_perl/5.24.3 /nix/store/414c03w4wd2d8d1l7yjilyfsw7qdih0p-perl-WebService-MusicBrainz-1.0.4/lib/perl5/site_perl /nix/store/3xdsflxwx6nh2fwfx5i6lc3lk9j2764i-perl-Mojolicious-7.71/lib/perl5/site_perl/5.24.3/x86_64-linux-thread-multi /nix/store/3xdsflxwx6nh2fwfx5i6lc3lk9j2764i-perl-Mojolicious-7.71/lib/perl5/site_perl/5.24.3 /nix/store/3xdsflxwx6nh2fwfx5i6lc3lk9j2764i-perl-Mojolicious-7.71/lib/perl5/site_perl /nix/store/yy0flplqglhqyds717wa3vsfm0azp1sq-perl-MusicBrainz-DiscID-0.03/lib/perl5/site_perl/5.24.3/x86_64-linux-thread-multi /nix/store/yy0flplqglhqyds717wa3vsfm0azp1sq-perl-MusicBrainz-DiscID-0.03/lib/perl5/site_perl/5.24.3 /nix/store/yy0flplqglhqyds717wa3vsfm0azp1sq-perl-MusicBrainz-DiscID-0.03/lib/perl5/site_perl /nix/store/cxdmh98g0lvl1dyq304c1lq7f90dh01f-perl-5.24.3/lib/perl5/site_perl/5.24.3/x86_64-linux-thread-multi /nix/store/cxdmh98g0lvl1dyq304c1lq7f90dh01f-perl-5.24.3/lib/perl5/site_perl/5.24.3 /nix/store/cxdmh98g0lvl1dyq304c1lq7f90dh01f-perl-5.24.3/lib/perl5/5.24.3/x86_64-linux-thread-multi /nix/store/cxdmh98g0lvl1dyq304c1lq7f90dh01f-perl-5.24.3/lib/perl5/5.24.3 .) at /nix/store/d2jcrcafkihml67rx5s0rr1lm7r4523g-abcde-2.8.1/bin/.abcde-musicbrainz-tool-wrapped line 19.
BEGIN failed--compilation aborted at /nix/store/d2jcrcafkihml67rx5s0rr1lm7r4523g-abcde-2.8.1/bin/.abcde-musicbrainz-tool-wrapped line 19.
```

This should be an easy fix for anyone who knows about Perl in nixpkgs.

### Steps to reproduce

1) Install `abcde` globally (not in `nix-shell`).
2) Make sure `~/.abcde.conf` includes `CDDBMETHOD=musicbrainz`.
3) Insert a CD.
4) Run `abcde`.

## Technical details

```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.42, NixOS, 18.09.git.649791c (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.2`
 - channels(root): `""`
 - nixpkgs: `/home/james/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/41789
