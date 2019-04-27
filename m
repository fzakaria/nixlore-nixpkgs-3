From: "ssnnoo" <ssnnoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gpg build fails on mac os x
Date: Sat, 27 Apr 2019 10:20:23 +0000
Message-ID: <60313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60313
X-GitHub-Login: ssnnoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

build of gpgme-1.13.0 fails on macosx

.
.
.
```
echo x > ./gpg-sample.stamp
GNUPGHOME=/private/var/folders/md/87dsz37906dfbk6j6jkp_gg00000gn/T/nix-build-gpgme-1.13.0.drv-0/gpgme-1.13.0/tests/gpg LC_ALL=C GPG_AGENT_INFO= top_srcdir=../.. gpg --batch --no-permission-warning \
               --import ./pubdemo.asc
gpg: keybox '/private/var/folders/md/87dsz37906dfbk6j6jkp_gg00000gn/T/nix-build-gpgme-1.13.0.drv-0/gpgme-1.13.0/tests/gpg/pubring.kbx' created
gpg: /private/var/folders/md/87dsz37906dfbk6j6jkp_gg00000gn/T/nix-build-gpgme-1.13.0.drv-0/gpgme-1.13.0/tests/gpg/trustdb.gpg: trustdb created
gpg: key 2D727CC768697734: public key "Alfa Test (demo key) <alfa@example.net>" imported
gpg: can't connect to the agent: File name too long
gpg: key FE180B1DA9E3B0B2: public key "Bob (demo key)" imported
gpg: can't connect to the agent: File name too long
gpg: key 413F4AF31AFDAB6C: public key "Charlie Test (demo key) <charlie@example.net>" imported
gpg: can't connect to the agent: File name too long
gpg: key EBA9F240EB9DC9E6: public key "Delta Test (demo key) <delta@example.net>" imported
gpg: can't connect to the agent: File name too long
gpg: key 318C1FAEFAEF6D1B: public key "Echelon (demo key)" imported
gpg: can't connect to the agent: File name too long
gpg: key D4BF57F37372E243: public key "Foxtrot Test (demo key) <foxtrot@example.net>" imported
gpg: can't connect to the agent: File name too long
gpg: key 168410A48FC282E6: public key "Golf Test (demo key) <golf@example.net>" imported
gpg: can't connect to the agent: File name too long
gpg: key 13DB965534C6E3F1: public key "Hotel Test (demo key) <hotel@example.net>" imported
gpg: can't connect to the agent: File name too long
gpg: key 1FE8FC6F04259677: public key "India Test (demo key) <india@example.net>" imported
gpg: can't connect to the agent: File name too long
gpg: key 0C820C71D2699313: public key "Juliet Test (demo key) <juliet@example.net>" imported
gpg: can't connect to the agent: File name too long
gpg: key AD1B0FAD43C2D0C7: public key "Kilo Test (demo key) <kilo@example.net>" imported
gpg: can't connect to the agent: File name too long
gpg: key 37CAB51FB79103F8: public key "Lima Test (demo key) <lima@example.net>" imported
gpg: can't connect to the agent: File name too long
gpg: key BE794852BE5CF886: public key "Mallory (demo key)" imported
gpg: can't connect to the agent: File name too long
gpg: key 25B00FD430CEC684: public key "November Test (demo key) <november@example.net>" imported
gpg: can't connect to the agent: File name too long
gpg: key 5F6356BA6D9732AC: public key "Oscar Test (demo key) <oscar@example.net>" imported
gpg: can't connect to the agent: File name too long
gpg: key 5D15E01D3FF13206: public key "Papa test (demo key) <papa@example.net>" imported
gpg: can't connect to the agent: File name too long
gpg: key 1C67EC133C661C84: public key "Quebec Test (demo key) <quebec@example.net>" imported
gpg: can't connect to the agent: File name too long
gpg: key 3BDBEDB1777FBED3: public key "Romeo Test (demo key) <romeo@example.net>" imported
gpg: can't connect to the agent: File name too long
gpg: key A5E67F7FA3AE3EA1: public key "Sierra Test (demo key) <sierra@example.net>" imported
gpg: can't connect to the agent: File name too long
gpg: key 58CB9A4C85A81F38: public key "Tango Test (demo key) <tango@example.net>" imported
gpg: can't connect to the agent: File name too long
gpg: key A94C0F75653244D6: public key "Uniform Test (demo key) <uniform@example.net>" imported
gpg: can't connect to the agent: File name too long
gpg: key 47AF4B6961F04784: public key "Victor Test (demo key) <victor@example.org>" imported
gpg: can't connect to the agent: File name too long
gpg: key DEF0F7B8EC67DBDE: public key "Whisky Test (demo key) <whisky@example.net>" imported
gpg: can't connect to the agent: File name too long
gpg: key 8979A6C5567FB34A: public key "XRay Test (demo key) <xray@example.net>" imported
gpg: can't connect to the agent: File name too long
gpg: key 9EEF34CD4B11B25F: public key "Yankee Test (demo key) <yankee@example.net>" imported
gpg: can't connect to the agent: File name too long
gpg: key 6BC4778054ACD246: public key "Zulu Test (demo key) <zulu@example.net>" imported
gpg: can't connect to the agent: File name too long
gpg: Total number processed: 26
gpg:               imported: 26
make[2]: *** [Makefile:1123: pubring-stamp] Error 2
make[2]: Leaving directory '/private/var/folders/md/87dsz37906dfbk6j6jkp_gg00000gn/T/nix-build-gpgme-1.13.0.drv-0/gpgme-1.13.0/tests/gpg'
make[1]: *** [Makefile:720: all-recursive] Error 1
make[1]: Leaving directory '/private/var/folders/md/87dsz37906dfbk6j6jkp_gg00000gn/T/nix-build-gpgme-1.13.0.drv-0/gpgme-1.13.0/tests'
make: *** [Makefile:534: all-recursive] Error 1
builder for '/nix/store/mfhjkmflnhmajqwkbsf5f2prq6dwqzaf-gpgme-1.13.0.drv' failed with exit code 2
error: build of '/nix/store/mfhjkmflnhmajqwkbsf5f2prq6dwqzaf-gpgme-1.13.0.drv' failed
```
### Steps to reproduce

nix-env -i gpgme

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.
```shell
nix-shell -p nix-info --run "nix-info -m"
these paths will be fetched (1.46 MiB download, 7.87 MiB unpacked):
  /nix/store/171bpg1afkf7viip3hp7h6z0qqcfx5wc-bash-interactive-4.4-p23-info
  /nix/store/2lg8zwayyvp9jmxgsv0pvg1rawk7xz34-bash-interactive-4.4-p23-dev
  /nix/store/5l3a9dl7fcgc0pj7xhsr5zviwlbc8bms-DarwinTools-1
  /nix/store/m1rhwwjbsw6z6w2k0fz0cg7jkhfd4nay-nix-info
  /nix/store/nz4nis3iyybzfcba7slbn50fgjbb23qx-bash-interactive-4.4-p23-doc
  /nix/store/p9swdwn1g807hwga8l5krdvyysdsdh91-readline-7.0p5
  /nix/store/r5f6lzwsi2jvq0015xk5c118iw2m2ipc-bash-interactive-4.4-p23-man
  /nix/store/rx77x01pv20r616z39m74wyjnym74gpr-bash-interactive-4.4-p23
copying path '/nix/store/nz4nis3iyybzfcba7slbn50fgjbb23qx-bash-interactive-4.4-p23-doc' from 'https://cache.nixos.org'...
copying path '/nix/store/5l3a9dl7fcgc0pj7xhsr5zviwlbc8bms-DarwinTools-1' from 'https://cache.nixos.org'...
copying path '/nix/store/171bpg1afkf7viip3hp7h6z0qqcfx5wc-bash-interactive-4.4-p23-info' from 'https://cache.nixos.org'...
copying path '/nix/store/r5f6lzwsi2jvq0015xk5c118iw2m2ipc-bash-interactive-4.4-p23-man' from 'https://cache.nixos.org'...
copying path '/nix/store/m1rhwwjbsw6z6w2k0fz0cg7jkhfd4nay-nix-info' from 'https://cache.nixos.org'...
copying path '/nix/store/p9swdwn1g807hwga8l5krdvyysdsdh91-readline-7.0p5' from 'https://cache.nixos.org'...
copying path '/nix/store/rx77x01pv20r616z39m74wyjnym74gpr-bash-interactive-4.4-p23' from 'https://cache.nixos.org'...
copying path '/nix/store/2lg8zwayyvp9jmxgsv0pvg1rawk7xz34-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...
 - system: `"x86_64-darwin"`
 - host os: `Darwin 18.5.0, macOS 10.14.4`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.2.2`
 - channels(sim): `"nixpkgs-19.09pre177248.ed1b59a98e7"`
 - nixpkgs: `/Users/xxx/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/60313
