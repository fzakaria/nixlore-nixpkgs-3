From: "ardumont" <ardumont@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Minidlna: Allow more configuration options
Date: Thu, 07 Mar 2019 18:49:32 +0000
Message-ID: <57036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57036
X-GitHub-Login: ardumont
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

"As a minidlna user", i'd like to have more setup option choices.

----

At the moment, we have the choice between:
- having a subset of options
- override completely the full configuration ("losing" the existing minimal subset)

This PR allows to:
- configure some other options
- configure the ones not yet disclosed in nix (extending the
  existing minimal subset). This matches what is done for example in the sshd service.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [x] other Linux distributions (debian with nix)

- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))

Added test on that service.
I followed the doc about tests [1] though which i think is a better link
https://nixos.org/nixos/manual/index.html#sec-nixos-tests

- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`

I'm still not sure what that does but it seems to have worked:
```
$ git reset --soft origin/master  # now there is wip
$ nix-shell -p nox --run "nox-review wip"
...
Result in /run/user/1000/nox-review-1xmyktwu
total 0
lrwxrwxrwx 1 tony tony 67 Mar  8 18:36 result -> /nix/store/l7lzfp2i0yizm7grylcrmkikm96hmx82-nixos-system-nixos-test
```
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)

Not sure i did this correctly:
```
$ git checkout master
$ nix-build -A minidlna
$ nix path-info -S ./result
/nix/store/1283pa3i7yyjpz7aana2rncq41qjwkxd-minidlna-1.2.1        141423736
$ git checkout minidlna-update-configuration
$ nix-build -A minidlna
$ nix path-info -S ./result
/nix/store/1283pa3i7yyjpz7aana2rncq41qjwkxd-minidlna-1.2.1        141423736

```
- [x] Assured whether relevant documentation is up to date
~> every new option opened has the docstring updated as well

- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).
as far as i could tell ;)

- [x] Tested execution of all binary files (usually in `./result/bin/`)

It's a service, i don't know how to test that without actually
installing it...  Any pointer on that is very welcome, thanks.  (I
searched quite some time at nixpkgs, nixos, and nix manuals without
quite the answer i hoped for)

So, i settled on testing it with my rpi3 (aarch64), so:
- [x] disabled the mainstream service
- [x] import this patched version
- [x] define what i wanted as setup

Excerpt:
```
  ...
  disabledModules = [ "services/networking/minidlna.nix" ];
  imports = [
    ./override-minidlna.nix  # <- the pr's patch
  ];
  services.minidlna = {
    enable = true;
    mediaDirs = [
      "PV,${path}/family"
      "V,${path}/judo"
      "V,${path}/courses"
    ];
    friendlyName = "rpi3";
    rootContainer = "B";
    extraConfig = ''
      album_art_names=Cover.jpg/cover.jpg/AlbumArtSmall.jpg/albumartsmall.jpg
      album_art_names=AlbumArt.jpg/albumart.jpg/Album.jpg/album.jpg
      album_art_names=Folder.jpg/folder.jpg/Thumb.jpg/thumb.jpg
      notify_interval=60
    '';
  };

```
- [x] built
- [x] installed
- [x] runs fine with the new configuration \m/
```
tony@kids> cat $(systemctl status minidlna.service  | grep minidlna.conf | awk '{print $7}')                                                                                                 ~
port=8200
friendly_name=rpi3
db_dir=/var/cache/minidlna
log_level=warn
inotify=yes
root_container=B
media_dir=PV,/family
media_dir=V,/judo
media_dir=V,/courses

album_art_names=Cover.jpg/cover.jpg/AlbumArtSmall.jpg/albumartsmall.jpg
album_art_names=AlbumArt.jpg/albumart.jpg/Album.jpg/album.jpg
album_art_names=Folder.jpg/folder.jpg/Thumb.jpg/thumb.jpg
notify_interval=60
```
Cheers,

---
GitHub: https://github.com/NixOS/nixpkgs/pull/57036
base-commit: 48af02a402e6f000a3cf1f1b46087e2d74638dc2
