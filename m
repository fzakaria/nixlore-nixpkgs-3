From: "SaltedFishesNG" <SaltedFishesNG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cryptsetup: make systemd token modules discoverable
Date: Sat, 20 Jun 2026 07:41:51 +0000
Message-ID: <487497.c4756884277@nixpkgs.nixlore.dev>
In-Reply-To: <487497@nixpkgs.nixlore.dev>
References: <487497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487497#issuecomment-4756884277
X-GitHub-Login: SaltedFishesNG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260620074151.FAxqFF6bG5lRvO-9Q_u2bzdJ6uBtU260ush5k1Zpe4E@z>

> I'm not sure. I am quite convinced that what we actually want is some kind of proper support for arbitrary plugins, with arbitrary applications linking `libcryptsetup`. But I don't know what kind of shape that should take.

cryptsetup doesn't truly need a compile-time dependency on systemd, it only needs to discover `${systemd}/lib/cryptsetup` at runtime.

I haven’t been able to find a better solution yet…

Alternatively, find a way to ensure that
`libcryptsetup-token-systemd-fido2.so`, `libcryptsetup-token-systemd-pkcs11.so` and `libcryptsetup-token-systemd-tpm2.so` appear in the `${systemdLibs}/lib/cryptsetup/` directory
