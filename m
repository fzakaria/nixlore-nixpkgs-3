From: "sjau" <sjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gegl hashsum mismatch in unstable
Date: Sat, 08 Apr 2017 19:32:04 +0000
Message-ID: <24752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24752
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Because VBox doesn't want to build on stable (https://github.com/NixOS/nixpkgs/issues/24751) I tried to use unstable ( nix-channel --add https://nixos.org/channels/nixos-unstable nixos
 ). However I get has mismatch:
```
*** Downloading ‘https://cache.nixos.org/nar/05afwlh7n4kg66535nyvjhv8dpas3q7apqpyf3w67s7w2zgk8mcs.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/c4m1fh7q0mgldz6vb0lxrkp4v7qqpp63-chromium-57.0.2987.110’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 1915k  100 1915k    0     0  4822k      0 --:--:-- --:--:-- --:--:-- 4824k

fetching path ‘/nix/store/qr0ldn0d77rcimkgagywsjzwpakf08h9-gcj-4.9.4’...
 40  346M   40  140M    0     0  6887k      0  0:00:51  0:00:20  0:00:31 6653k
*** Downloading ‘https://cache.nixos.org/nar/05ibaabamdrphkwvdw8l7v7gbiimj722p5v0psyb9i6286cxj57r.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/qr0ldn0d77rcimkgagywsjzwpakf08h9-gcj-4.9.4’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  448k  100  448k    0     0   298k      0  0:00:01  0:00:01 --:--:--  298k

hash mismatch in downloaded path ‘/nix/store/wqalr2ir7r2yq6w4490i0wrn71dpaa07-gegl-0.2.0’: expected fadb3cc66e81ae93c87dda797ade9847ed558ce84079d0a60c2eb6c3c7e65a6f, got 89318abea711e649f06af56d59af76722e0d4a0a577399fa46792a0d3570cd9b
fetching path ‘/nix/store/nnnqp3pkdfnzyvjfr4c2bswqcd0v4zx9-gtkhtml-3.32.2’...
killing process 22731
killing process 23180
killing process 23185
killing process 23171
fetching path ‘/nix/store/m0c0s1ykj7c902sa1bqzmggp5alcgrhd-pango-1.40.4-bin’...
fetching path ‘/nix/store/fpw8xngbjchl893lccwwmn72vxr03nqj-pinentry-0.9.7’...
fetching path ‘/nix/store/i7p17m3x2ba6jbdrw6a5i8z6lxskidxm-poppler-utils-0.50.0’...
fetching path ‘/nix/store/fyrf48s9qaydvn6f6virdlsxkv1c9snl-pulseaudio-10.0’...
cannot build derivation ‘/nix/store/3wl9sdq34qxf8ak2dck86gdd4m7ill1a-system-path.drv’: 1 dependencies couldn't be built
killing process 23189
killing process 23188
killing process 23187
killing process 23186
cannot build derivation ‘/nix/store/nd0plvl6azc8xpcs0jyp4sh8515z3i3i-nixos-system-subi-17.09pre105156.3f00bce59b.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/nd0plvl6azc8xpcs0jyp4sh8515z3i3i-nixos-system-subi-17.09pre105156.3f00bce59b.drv’ failed
```
## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)

17.03.904.645137cdc9 (Gorilla)

* Nix version: (run `nix-env --version`)

nix-env (Nix) 1.11.8

* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)

"17.09pre105156.3f00bce59b"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24752
