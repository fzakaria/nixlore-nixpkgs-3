From: "snue" <snue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netdata: 2.12.3 -> 2.13.2
Date: Sun, 20 Dec 2026 11:17:00 +0000
Message-ID: <590575.c7885670805@nixpkgs.nixlore.dev>
In-Reply-To: <590575@nixpkgs.nixlore.dev>
References: <590575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590575#issuecomment-7885670805
X-GitHub-Login: snue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220111700.VzaDLiTaKxIi31uudVywtAKPB8UvB40yiu_Ifmvgpa0@z>

@rhoriguchi I'm seeing hash mismatches for the dashboard download again 😿 and some other dependency failures for the security wrappers (likely just fallout of the hash mismatch when building the tests). The regular build without CloudUI seems to succeed. My aarch64 builder is offline today. I should be able to get aarch64-linux builds tomorrow.

```
┃ error: Cannot build '/nix/store/li73jhmif3247lh0dv9qx0bmkbdc1ffk-dashboard-v3-add.patch.drv'.
┃        Reason: 1 dependency failed.
┃        Output paths:
┃          /nix/store/v89lkaf06qzl2z08r2h2k6rrmz000l0f-dashboard-v3-add.patch
┃ error: hash mismatch in fixed-output derivation '/nix/store/20zpxyr1hbi555fbrr30xpkljcfkabkf-source.drv':
┃          specified: sha256-aUJ3BnnBYcdv6kIas6RRTarzJzsqz2bS4Q1WxWCZns0=
┃             got:    sha256-Dv/xc2FrviddlV3FxAvBCVmaqWU8MsRQjf3qGpLRfW8=
```
