From: "work-jdannenberg" <work-jdannenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux-firmware: ath11k wifi broken (affecting a lot of AMD Thinkpads)
Date: Tue, 29 Dec 2026 09:28:33 +0000
Message-ID: <608412.c8180948795@nixpkgs.nixlore.dev>
In-Reply-To: <608412@nixpkgs.nixlore.dev>
References: <608412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/608412#issuecomment-8180948795
X-GitHub-Login: work-jdannenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229092833.cSvINwkZW8XEc1xyEZt9RgQV0nkNHzz7H_p9pEaJ0Fs@z>

I have no idea how this is usually handled but my opinion is:

1. This is a regression for release-26.11 / stable. Either [something along the line of @arbywrk's PR](https://github.com/NixOS/nixpkgs/pull/608652) is backported or linux-firmware is reverted to `20261124` for stable altogether
2. For unstable / master it is not fully clear to me. [Upstream is holding the revert](https://gitlab.com/kernel-firmware/linux-firmware/-/merge_requests/1485#note_4590623012) because they don't want to trade regressions. So for an unknown number of users other things might have been fixed in unstable so far.
