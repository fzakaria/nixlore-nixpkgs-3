From: "CHN-beta" <CHN-beta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptsetup: make systemd token modules discoverable
Date: Thu, 18 Jun 2026 07:46:59 +0000
Message-ID: <487497.rc3434056989@nixpkgs.nixlore.dev>
In-Reply-To: <487497.patch.274a1a9f7bae@nixpkgs.nixlore.dev>
References: <487497@nixpkgs.nixlore.dev> <487497.patch.274a1a9f7bae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487497#discussion_r3434056989
X-GitHub-Login: CHN-beta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260618074659.sbp2aRb00KBxCk1MsMUZ8JmVGzxnRlgfy52fZfM6HkQ@z>

> diff --git a/pkgs/by-name/cr/cryptsetup/package.nix b/pkgs/by-name/cr/cryptsetup/package.nix

Instead of relying on `withLuks2ExternalTokens` or `systemdTokensSupport`, we should use `stdenv.hostPlatform.isStatic`.
The cryptsetup which is used to build systemd should not be configured with `--disable-external-tokens` and `with-luks2-external-tokens-path`, or my VPS disk will failed to be decrypted.
