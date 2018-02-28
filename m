From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Flatpak
Date: Wed, 28 Feb 2018 16:01:49 +0000
Message-ID: <33371.c369287019@nixpkgs.nixlore.dev>
In-Reply-To: <33371@nixpkgs.nixlore.dev>
References: <33371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33371#issuecomment-369287019
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

More path patching and adding some dependencies fixed most of the tests:

```
SUMMARY: total=16; passed=9; skipped=0; failed=7; user=279.1s; system=38.6s; maxrss=507736
FAIL: Flatpak/test-bundle.sh.test (Child process exited with code 1)
FAIL: Flatpak/test-extensions.sh.test (Child process exited with code 1)
FAIL: Flatpak/test-run-deltas.sh.test (Child process exited with code 1)
FAIL: Flatpak/test-run-system.sh.test (Child process exited with code 1)
FAIL: Flatpak/test-run-system-deltas.sh.test (Child process exited with code 1)
FAIL: Flatpak/test-bundle-system.sh.test (Child process exited with code 1)
FAIL: Flatpak/test-run.sh.test (Child process exited with code 1)
error: command `gnome-desktop-testing-runner' did not succeed (exit code 2)
```

The seven remaining tests depend on generating a _platform_, which I did by copying a Nix store closure to the export `$DIR` and adding symlinks from FHS in the `$DIR`. This however fails, as `flatpak build-export` seems to discard files outside `$DIR/usr`. I have opened an [upstream issue](https://github.com/flatpak/flatpak/issues/1460) asking about that.
