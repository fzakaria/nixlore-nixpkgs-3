From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchpatch: ignores file renames
Date: Sun, 15 Nov 2020 00:32:11 +0000
Message-ID: <32084.c727286714@nixpkgs.nixlore.dev>
In-Reply-To: <32084@nixpkgs.nixlore.dev>
References: <32084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32084#issuecomment-727286714
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@arapov We would need a `fetchpatch2` in order not to break the old hashes. And we would also need to change `patchutils` to support renames, 0.3.4 does not support it according to https://github.com/NixOS/nixpkgs/issues/32084#issuecomment-347094462, even though it is supposed to preserve some `git` metadata. Looking at the [changelogs of the newer version](https://github.com/twaugh/patchutils/releases) they did not add that either.

**Edit:** There is a long-standing issue open https://github.com/twaugh/patchutils/issues/22, no-one probably found time to implement it yet. Nor implement a custom, more fitting tool as proposed above.
