From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grub2: fix cross-musl build and avoid leaking build bash, add maintainer
Date: Fri, 01 Jan 2027 21:50:02 +0000
Message-ID: <593013.c8291756499@nixpkgs.nixlore.dev>
In-Reply-To: <593013@nixpkgs.nixlore.dev>
References: <593013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593013#issuecomment-8291756499
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270101215002.3zHBpkWPpTe5sZh0S3hYoEM-6nLJgpBgVGTlMzo9_FM@z>

> Are you _absolutely sure_ that you want to pick up maintenance here?

Yes, I'm sure.

GRUB is still nixos's default bootloader option and what the installer iso relies on for uefi booting, so it's too important to sit unmaintained. Our nixpkgs already has solid automation for surfacing issues (update bots, the security tracker, etc.), but with no maintainers those pings go nowhere and issues or PRs easily get buried in the backlog until a committer happens to stumble across them. Having at least one maintainer means someone gets pinged and keeps an eye on it.

I did hesitate at first given how critical the package is, since I can't promise instant turnaround every time. Still, if nobody steps up it stays orphaned, and since we're all volunteers here, expecting on-call response from anyone is unrealistic anyway. Right now I'm fairly responsive and around consistently, and on the package side the ongoing work is mostly security backports and the occasional release update, which feels manageable.
