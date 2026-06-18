From: "CHN-beta" <CHN-beta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cryptsetup: make systemd token modules discoverable
Date: Thu, 18 Jun 2026 07:42:36 +0000
Message-ID: <487497.c4739322930@nixpkgs.nixlore.dev>
In-Reply-To: <487497@nixpkgs.nixlore.dev>
References: <487497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487497#issuecomment-4739322930
X-GitHub-Login: CHN-beta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260618074236.L-5EgkKTANJMo2zt6LP66gonR-PbBIiGCzOjpZR9qLQ@z>

This pr caused my VPS disk to fail to be decrypted with systemd-cryptsetup in initrd. This was not the case before this pr was applied. My disk was encrypted with a PKCS#11 token (Yubikey).
So I think `--disable-external-tokens` should **NOT** be configured in the cryptsetup which acts as a `buildInputs` of systemd.
