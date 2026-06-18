From: "SaltedFishesNG" <SaltedFishesNG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cryptsetup: make systemd token modules discoverable
Date: Thu, 18 Jun 2026 13:16:20 +0000
Message-ID: <487497.rc3436051652@nixpkgs.nixlore.dev>
In-Reply-To: <487497.rc3435733743@nixpkgs.nixlore.dev>
References: <487497@nixpkgs.nixlore.dev> <487497.rc3435733743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487497#discussion_r3436051652
X-GitHub-Login: SaltedFishesNG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260618131620.WKdQZAIUYvpncfX2TC7P4nqTFIUOZLPGBmHon0KNt6A@z>

> diff --git a/pkgs/by-name/cr/cryptsetup/package.nix b/pkgs/by-name/cr/cryptsetup/package.nix

systemdLibs doesn't contain the required files, while systemd does provide all three token modules under `lib/cryptsetup/`:
`libcryptsetup-token-systemd-fido2.so` `libcryptsetup-token-systemd-pkcs11.so` `libcryptsetup-token-systemd-tpm2.so`
