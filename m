From: "brudel" <brudel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claude-desktop: init at 19.39161.1
Date: Thu, 03 Dec 2026 04:38:47 +0000
Message-ID: <587988.c7367888543@nixpkgs.nixlore.dev>
In-Reply-To: <587988@nixpkgs.nixlore.dev>
References: <587988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587988#issuecomment-7367888543
X-GitHub-Login: brudel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261203043847.id24nVmanUv-J6s1qEYgKMLwXc3Z6ndxJQxs94AfA7s@z>

Version bump: 6.28899.6 -> 18.19841.1
Remove `withKwallet` option because now KWallet is read directly over D-Bus. So the option is not needed anymore and would break the build.

Other changes:
Remove substituteInPlace in `searchProvider.js`: pattern changed because `searchProvider.js` was minified, and "claude-desktop" is enough to find the binary.
Remove substituteInPlace in the .desktop: works without it, seems to be the default on most of nixpkgs, and avoid errors on users copying the .desktop around.

.desktop tested directly, KWallet and searchProvider.js simulating interaction over D-Bus.
