From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnome3.gnome-keyring fails test suite on i686
Date: Tue, 27 Nov 2018 16:40:08 +0000
Message-ID: <51121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51121
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I recently tried to install NixOS with gnome on a i686 machine, but ran into trouble when `gnome-keyring` would not pass its test suite. The issue does not seem to exist on `x86-64`.  The issue exists in both recent versions of `nixos-18.09` as well as `master`:

~~~
ERROR:pkcs11/gkm/test-data-der.c:639:test_write_pkcs8_encrypted: assertion failed: (res == GKM_DATA_SUCCESS)
FAIL: test-data-der 18 /gkm/data-der/write_pkcs8_encrypted
ERROR: test-data-der process failed: 250

ERROR:pkcs11/gnome2-store/test-gnome2-private-key.c:147:test_save_private_key: assertion failed: (gkm_data_der_read_private_pkcs8_crypted (data, "booo", 4, &sexp) == GKM_DATA_SUCCESS)
FAIL: test-gnome2-private-key 2 /gnome2-store/private-key/save
ERROR: test-gnome2-private-key process failed: 250
~~~

---
GitHub: https://github.com/NixOS/nixpkgs/issues/51121
