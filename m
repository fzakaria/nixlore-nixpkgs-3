From: "SaltedFishesNG" <SaltedFishesNG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cryptsetup: make systemd token modules discoverable
Date: Sat, 07 Feb 2026 04:21:14 +0000
Message-ID: <487497.c3863545212@nixpkgs.nixlore.dev>
In-Reply-To: <487497@nixpkgs.nixlore.dev>
References: <487497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487497#issuecomment-3863545212
X-GitHub-Login: SaltedFishesNG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260207042114.HtziZKlmUwTU37NmW64otDY0fAx4R20jghYZ_CZ9sjM@z>

> It's possible we may have to enable the tokens in systemd to get this working. I was able to get a minimal compiled with cryptsetup that had one of the tokens, but no TPM or FIDO2, which is another part of the reason I went to the runpath solution.

I believe we should ascertain whether the user's system incorporates systemd. Should the user opt to forgo systemd, it is highly probable that they would also have no requirement for withLuks2ExternalTokens.

After all, cryptsetup merely references the systemd library, and it does not appear to increase the package size on devices that already utilise systemd.
