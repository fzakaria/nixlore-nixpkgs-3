From: "kampka" <kampka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql: Add ensureExtensions option to service setup
Date: Sun, 15 Dec 2019 13:11:01 +0000
Message-ID: <75688.c565808355@nixpkgs.nixlore.dev>
In-Reply-To: <75688@nixpkgs.nixlore.dev>
References: <75688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75688#issuecomment-565808355
X-GitHub-Login: kampka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Currently there is some disagreement about how far down the `ensure*` path we want to go: #68353

Well, I am definitely on the pro-ensure side of the discussion, specifically because services need to handle privilege escalation escalation to setup their databases / users / extensions / etc. Not having this will probably lead to more services having `<service>-setup.service` jobs in the future which will have to be maintained everywhere for compatibility.

> There is also a PR which aims to implement this functionality in a more declarative way: #72365
> It might be more efficient to close this PR and work together with other community members working on this topic. Your call.

I have left some comments on that PR. Generally, I am not against collaborating on this topic.
However, that issue is already pending for a couple of month now, mainly because of "political taint".
Since I have no personal stake in this issue other than further cleaning up the codebase, I have no intention of pushing it through atm. so closing it probably makes sense.
