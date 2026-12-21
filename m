From: "kilianar" <kilianar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libfprint: don't install tests
Date: Mon, 21 Dec 2026 19:36:17 +0000
Message-ID: <605629.c7924129595@nixpkgs.nixlore.dev>
In-Reply-To: <605629@nixpkgs.nixlore.dev>
References: <605629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605629#issuecomment-7924129595
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I thought about this as well, but the generated `.test` files reference the build directory all over the place, so we'd probably need to fix that before they're of any use in `installedTests`. For example:

```ini
[Test]
Type=session
# We can't use TestEnvironment as per
#  https://gitlab.gnome.org/GNOME/gnome-desktop-testing/-/issues/1
Exec=env G_DEBUG=fatal-warnings G_MESSAGES_DEBUG=all G_TEST_SRCDIR=/build/source/tests G_TEST_BUILDDIR=/build/source/build/tests FP_DEVICE_EMULATION=1 FP_DRIVERS_ALLOWLIST=aes2501 FP_PRINTS_PATH=/build/source/examples/prints LD_LIBRARY_PATH=/nix/store/3lc2vvjjv6hgdz629rjvlrrirbx6whpi-libfprint-1.94.100/lib /nix/store/3lc2vvjjv6hgdz629rjvlrrirbx6whpi-libfprint-1.94.100/libexec/installed-tests/libfprint-2/umockdev-test.py /nix/store/3lc2vvjjv6hgdz629rjvlrrirbx6whpi-libfprint-1.94.100/share/installed-tests/libfprint-2/aes2501
```
