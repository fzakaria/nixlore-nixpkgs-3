From: "ndenissov" <ndenissov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] cloud-hypervisor: fix GHSA-v7p5-939x-236r (CVE-2026-149223)
Date: Tue, 22 Dec 2026 03:51:13 +0000
Message-ID: <605351.c7936235391@nixpkgs.nixlore.dev>
In-Reply-To: <605351@nixpkgs.nixlore.dev>
References: <605351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605351#issuecomment-7936235391
X-GitHub-Login: ndenissov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222035113.qfzdLwDt6jJzNrxU2-1osnm2gq0gDkrrooN91fo_4pg@z>

> We opted not to do this backport because 1) it's a breaking change and 2) 26.05 goes out of support 10 days from now. Users should upgrade to 26.11 instead of us breaking them in the last 10 days of support.

Switched this PR to a minimal 1-line patch backported from upstream commit [5b8ecd4eeb30369015955604fbf2f1959b83a2d0](https://github.com/cloud-hypervisor/cloud-hypervisor/commit/5b8ecd4eeb30369015955604fbf2f1959b83a2d0) on top of `53.1`, so there are no breaking changes.

Even though `release-26.05` is close to EOL, marking `cloud-hypervisor` insecure breaks evaluation out of the box for setups using `libvirtd`/`virtchd.service`. It makes sense to leave `release-26.05` in a working state before it goes out of support, and this patch is a small, clean way to do that. Built cleanly on `x86_64-linux` (`cloud-hypervisor v53.1.0`, `versionCheckPhase` passed).

If you'd still rather leave it as-is given the upcoming EOL, let me know and I'll close the PR.
