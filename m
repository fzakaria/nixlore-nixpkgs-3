From: "shelvacu" <shelvacu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] losslesscut: fix and enhance unstable version updating and fix the unstable version date
Date: Thu, 17 Dec 2026 19:03:03 +0000
Message-ID: <602117.r6397876921@nixpkgs.nixlore.dev>
In-Reply-To: <602117@nixpkgs.nixlore.dev>
References: <602117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602117#pullrequestreview-6397876921
X-GitHub-Login: shelvacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

So, the reason we are shipping an `-unstable` version in the first place is because of a single commit that updates electron, right? I was fine with that when the assumption was, surely mifi will include that in the next version. Since that's not the case, I'd instead much rather keep that as a patch that we apply, and just clone releases like normal. That should avoid the need for all of this code.

If we can switch to release + patch this is all irrelevant but: I find myself struggling to properly review this code. I don't really understand what situations you're accomodating, and why so much is needed. I assume the automated updater will be calling the script with no args, so when do you want to call it with args?
