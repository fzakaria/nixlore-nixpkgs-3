From: "toraritte" <toraritte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: google-cloud-sdk-222.0.0: "The signurl command requires the pyopenssl library"
Date: Tue, 20 Aug 2019 16:51:11 +0000
Message-ID: <67094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67094
X-GitHub-Login: toraritte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Getting the error when trying to generate a signed URL:
```
$ gsutil signurl -d 10m service_account.json gs://bucket/file

CommandException: The signurl command requires the pyopenssl library (try pip install pyopenssl or easy_install pyopenssl)
```
It is more than possible that I am doing something wrong because I can see `pyopenssl` as a dependency in [the package's `default.nix`](https://github.com/NixOS/nixpkgs/blob/5e5a51f7868df98d6db4331bb6cf149040ce474a/pkgs/tools/admin/google-cloud-sdk/default.nix#L10), and in the output when installing the package:
```
$ nix-env -iA nixos.google-cloud-sdk

installing 'google-cloud-sdk-222.0.0'
these paths will be fetched (26.14 MiB download, 185.08 MiB unpacked):
  /nix/store/26ani5lvmf4yanr8m7jc1z3irdk16yqg-gdbm-1.18.1
  /nix/store/4wkmn4v3ah06wkincrpqqqwwnvg8fdxd-readline-6.3p08
  /nix/store/6miw9n0c4pq1szgn1smzw5k821yswnnq-python2.7-pyOpenSSL-19.0.0
  /nix/store/6nz66xsx5nmk5dcbf154xfnx6j30qxng-python-2.7.16
  /nix/store/a0rz4s781sw9gfi2hvncw577ahh74x3r-libffi-3.2.1
  /nix/store/iqr5r6i8lc4jxbs0pllqxccwzn53mgag-db-5.3.28
  /nix/store/k3wwd408i8qjrg7rnx4zpd3w1afkjx4l-python2.7-cryptography-2.5
  /nix/store/kk2lcd28a6b3j3yb1xmhqv164l0v59j0-openssl-1.0.2r
  /nix/store/ksw6qcga7fvd6ya5y9mx8amlwl9zqpys-python2.7-cffi-1.12.1
  /nix/store/l92cg3agcrj8wli978jrkafb4kbhlvnq-sqlite-3.28.0
  /nix/store/qkpvxg4hh4a7w0ss8ychw3gfgx4iam3q-google-cloud-sdk-222.0.0
  /nix/store/va73fgg030fwimmjpalap5f3wbmnbgz6-python2.7-crcmod-1.7
  /nix/store/xq0di4f3zfz5ycdjivwmm5i43qgmmm2a-python2.7-setuptools-40.8.0
copying path '/nix/store/6miw9n0c4pq1szgn1smzw5k821yswnnq-python2.7-pyOpenSSL-19.0.0' from 'https://cache.nixos.org'...
copying path '/nix/store/26ani5lvmf4yanr8m7jc1z3irdk16yqg-gdbm-1.18.1' from 
 https://cache.nixos.org'...
copying path '/nix/store/iqr5r6i8lc4jxbs0pllqxccwzn53mgag-db-5.3.28' from 'https://cache.nixos.org'...
copying path '/nix/store/a0rz4s781sw9gfi2hvncw577ahh74x3r-libffi-3.2.1' from 'https://cache.nixos.org'...
copying path '/nix/store/kk2lcd28a6b3j3yb1xmhqv164l0v59j0-openssl-1.0.2r' from 'https://cache.nixos.org'...
copying path '/nix/store/l92cg3agcrj8wli978jrkafb4kbhlvnq-sqlite-3.28.0' from 'https://cache.nixos.org'...
copying path '/nix/store/4wkmn4v3ah06wkincrpqqqwwnvg8fdxd-readline-6.3p08' from 'https://cache.nixos.org'...
copying path '/nix/store/6nz66xsx5nmk5dcbf154xfnx6j30qxng-python-2.7.16' from 'https://cache.nixos.org'...
copying path '/nix/store/ksw6qcga7fvd6ya5y9mx8amlwl9zqpys-python2.7-cffi-1.12.1' from 'https://cache.nixos.org'...
copying path '/nix/store/k3wwd408i8qjrg7rnx4zpd3w1afkjx4l-python2.7-cryptography-2.5' from 'https://cache.nixos.org'...
copying path '/nix/store/xq0di4f3zfz5ycdjivwmm5i43qgmmm2a-python2.7-setuptools-40.8.0' from 'https://cache.nixos.org'...
copying path '/nix/store/va73fgg030fwimmjpalap5f3wbmnbgz6-python2.7-crcmod-1.7' from 'https://cache.nixos.org'...
copying path '/nix/store/qkpvxg4hh4a7w0ss8ychw3gfgx4iam3q-google-cloud-sdk-222.0.0' from 'https://cache.nixos.org'...
building '/nix/store/m2667b4ibch358rrzxb0ahp8afj2vf9z-user-environment.drv'...
created 1927 symlinks in user environment
```

**To Reproduce**
Try generating a signed URL.

**Expected behavior**
It should generate a signed URL (as described at https://cloud.google.com/storage/docs/access-control/signing-urls-with-helpers)

**Metadata**
```
$ nix run nixpkgs.nix-info -c nix-info -m

[1 copied, 0.0 MiB DL]
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.59, NixOS, 19.03.173116.f4fcdac99fa (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(toraritte): `""`
 - channels(root): `"nixos-19.03.173228.93ea6db29cc, nixos-unstable-19.09pre187507.525eaf407d4, nixpkgs-unstable
-19.09pre187222.002b853782e"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Thank you for looking into this!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/67094
