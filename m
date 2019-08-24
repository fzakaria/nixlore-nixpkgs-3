From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yubikey-manager: 2.1.1 -> 3.1.0
Date: Sat, 24 Aug 2019 03:16:56 +0000
Message-ID: <67276.c524513166@nixpkgs.nixlore.dev>
In-Reply-To: <67276@nixpkgs.nixlore.dev>
References: <67276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67276#issuecomment-524513166
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Fails on `darwin` with.

Those files don't exist in `yubikey-manager`, but they do in `pyscard` -- is that where you're seeing the failure?

1) I should send the update to 1.9.9 (242f916d2ee638b606640974c7eb95cfb6536177 and follow-up 844420ec4c10c1504df35ffb1492fa1894714757), maybe that helps?
2) pyscard patches the path to pcsclite's ".so" library-- does Darwin work without a similar substitution? Just curious :).
