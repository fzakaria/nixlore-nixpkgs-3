From: "SaltedFishesNG" <SaltedFishesNG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cryptsetup: make systemd token modules discoverable
Date: Fri, 06 Feb 2026 13:45:56 +0000
Message-ID: <487497.c3860572957@nixpkgs.nixlore.dev>
In-Reply-To: <487497@nixpkgs.nixlore.dev>
References: <487497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487497#issuecomment-3860572957
X-GitHub-Login: SaltedFishesNG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260206134556.MRmqqMIHbtbqBMy8qiDoeODMLumSljAoM-FwFxp9O9M@z>

Undo the changes and revert to the previous solution?

However, we may need to find a method such as `withLuks2ExternalTokens ? (!stdenv.hostPlatform.isStatic && ???.isMinimal)`.
I am referring to resolving the potential issue of running into is closure size mentioned by @numinit.
