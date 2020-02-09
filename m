From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/17]_flatpak:_1.4.2_=E2=86=92_1.6.1?=
Date: Sun, 09 Feb 2020 05:18:04 +0000
Message-ID: <79416.c583806004@nixpkgs.nixlore.dev>
In-Reply-To: <79416@nixpkgs.nixlore.dev>
References: <79416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79416#issuecomment-583806004
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Got it down to three tests if the new fixes did not break the previous one:

```
FAIL: flatpak/test-bundle@user.wrap.test (Child process exited with code 1)
FAIL: flatpak/test-run@user,deltas.wrap.test (Child process exited with code 1)
FAIL: flatpak/test-run@user,nodeltas.wrap.test (Child process exited with code 1)
```

But now it fails in https://github.com/flatpak/flatpak/blob/1.6.1/tests/test-bundle.sh#L75 and https://github.com/flatpak/flatpak/blob/1.6.1/tests/test-run.sh#L56.

```
++ assert_has_file /tmp/test-flatpak-kny6B5/home/share/flatpak/exports/share/applications/mimeinfo.cache
++ test -f /tmp/test-flatpak-kny6B5/home/share/flatpak/exports/share/applications/mimeinfo.cache
++ echo 'Couldn'\''t find '\''/tmp/test-flatpak-kny6B5/home/share/flatpak/exports/share/applications/mimeinfo.cache'\'''
Couldn't find '/tmp/test-flatpak-kny6B5/home/share/flatpak/exports/share/applications/mimeinfo.cache'
```

This is the command that fails:

`env TEST_SKIP_CLEANUP=1 FLATPAK_TESTS_DEBUG=1 OT_TESTS_DEBUG=1 nix run -f . gnome-desktop-testing ostree -c gnome-desktop-testing-runner -d $(nix-build -A flatpak.installedTests --no-out-link)/share -t 1800 flatpak/test-bundle@user.wrap.test`

I noticed that it gets fixed just by adding `desktop-file-utils` to `PATH`:

`env TEST_SKIP_CLEANUP=1 FLATPAK_TESTS_DEBUG=1 OT_TESTS_DEBUG=1 "PATH="$(nix-build -A desktop-file-utils --no-out-link)"/bin:$PATH" nix run -f . gnome-desktop-testing ostree -c gnome-desktop-testing-runner -d $(nix-build -A flatpak.installedTests --no-out-link)/share -t 1800 flatpak/test-bundle@user.wrap.test`

So in 3217f20, I hardcoded all the binary paths referring to all the `desktop-file-utils` utilities I could find. But, AARGH, that does not seem to have any effect on the result of the two commands.
