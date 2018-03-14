From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Flatpak
Date: Wed, 14 Mar 2018 18:41:15 +0000
Message-ID: <33371.c373132081@nixpkgs.nixlore.dev>
In-Reply-To: <33371@nixpkgs.nixlore.dev>
References: <33371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33371#issuecomment-373132081
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks to Alex Larsson’s help, all flatpak tests are passing when ran using `env XDG_DATA_DIRS=$(nix-build -A flatpak.installedTests)/share nix-shell -p gnome-desktop-testing --run 'gnome-desktop-testing-runner'`

They are failing inside VM (`nix-build nixos/release.nix -A  tests.flatpak.x86_64-linux`) for some reason, though. Anyone wants to debug this?

The other remaining thing is the `xdg-desktop-portal` test:

```ShellSession
$ env XDG_DATA_DIRS=$(nix-build -A xdg-desktop-portal.installedTests)/share nix-shell -p gnome-desktop-testing --run 'gnome-desktop-testing-runner'
Running test: xdg-desktop-portal/testdb.test
# random seed: R02S96c908b19a997bd490ee5a1c7b37f3bd
1..3
# Start of db tests
ok 1 /db/open
ok 2 /db/serialize
ok 3 /db/modify
# End of db tests
PASS: xdg-desktop-portal/testdb.test
Running test: xdg-desktop-portal/test-doc-portal.test
# random seed: R02Sd6bf1a368da82934ef9075bc1dc39bf9
outdir: /tmp/xdp-test-2E80FZ
**
xdg-desktop-portal:ERROR:tests/test-doc-portal.c:453:global_setup: assertion failed (error == NULL): GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name org.freedesktop.portal.Documents was not provided by any .service files (g-dbus-error-quark, 2)
# xdg-desktop-portal:ERROR:tests/test-doc-portal.c:453:global_setup: assertion failed (error == NULL): GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name org.freedesktop.portal.Documents was not provided by any .service files (g-dbus-error-quark, 2)
cleaning up pid 12915
FAIL: xdg-desktop-portal/test-doc-portal.test (Child process killed by signal 6)
SUMMARY: total=2; passed=1; skipped=0; failed=1; user=0.0s; system=0.0s; maxrss=5008
FAIL: xdg-desktop-portal/test-doc-portal.test (Child process killed by signal 6)
```

For some reason the service is not recognized even though I listed it in `services.dbus.packages`. Has anyone any idea how to fix that?
