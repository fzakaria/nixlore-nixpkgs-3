From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coreutils: fix musl cross compilation
Date: Mon, 13 May 2019 17:43:13 +0000
Message-ID: <61250.c491918924@nixpkgs.nixlore.dev>
In-Reply-To: <61250@nixpkgs.nixlore.dev>
References: <61250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61250#issuecomment-491918924
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tobim @matthewbauer OK, I think I found at least the NixOS-related answer:

The machine I built on actually had `sandbox = false`. I've reproduced that this creates the issue on a completely new throwaway NixOS machine. Switching to `sandbox = true` on that machine makes the build succeed (and significantly reduces the number of tests run, to the `TOTAL: 332` that you've posted).

This means that when the sandbox is on, the relevant test simply does not run, because `Timezones database not found` in the sandbox.

But the problem remains that the test shouldn't fail; if times are parsed incorrectly somehow, we probably want to get that fixed.

I've posted the problem on the coreutils mailing list: https://lists.gnu.org/archive/html/coreutils/2019-05/msg00031.html
