From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bot comments are distracting
Date: Fri, 16 Mar 2018 20:41:47 +0000
Message-ID: <37181.c373839092@nixpkgs.nixlore.dev>
In-Reply-To: <37181@nixpkgs.nixlore.dev>
References: <37181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37181#issuecomment-373839092
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree w.r.t. @GrahamCOfBorg. It usually does 3 comments about the build status per PR.

> Doesn't GitHub have some interface to filter out such comments in the web UI?'

AFAIK, no option for "hiding" comments, but some APIs might give similar functionality. Two options I think might be doable:

- Add build updates to end of PR body text (needs permissions). Fairly straightforward but could conflict with user editing text manually.
- Use the "statuses API". This was already done for "eval" but not for "build" - don't know if there was a reason for this. You can provide text and a URL that accompanies this.
