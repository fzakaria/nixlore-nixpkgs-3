From: "SaltedFishesNG" <SaltedFishesNG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cryptsetup: make systemd token modules discoverable
Date: Tue, 10 Feb 2026 15:37:56 +0000
Message-ID: <487497.c3878635833@nixpkgs.nixlore.dev>
In-Reply-To: <487497@nixpkgs.nixlore.dev>
References: <487497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487497#issuecomment-3878635833
X-GitHub-Login: SaltedFishesNG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260210153756.-EyJBaXnxXZrodUMPNEgVqUa9WT07uWwz7GbRqjtuNE@z>

> Is there an upstream bug about this, or is a result of some of our packaging? This sounds like a serious limitation.

This is actually a functional gap, as systemd was never intended to replace cryptsetup. (I'm referring to the absence of the --token-only option in systemd-cryptsetup.)

Moreover, this PR is specifically designed to address the issue where cryptsetup's --token-only parameter fails to locate the library.
