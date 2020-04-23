From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: acme/lego causes account rate limits
Date: Thu, 23 Apr 2020 14:28:00 +0000
Message-ID: <85861.c618426746@nixpkgs.nixlore.dev>
In-Reply-To: <85861@nixpkgs.nixlore.dev>
References: <85861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85861#issuecomment-618426746
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aha; yes I see. Thanks for the digging. This makes sense. I think your assesment is completely correct.

@rkoe from what I remember; and correct me if I am wrong, `simp_le` actually created an account per domain; instead of an account per email. The current situation is hence dramatically better than before as one account can be re-used for multiple domains exactly to resolve rate-limits.


> * Will this happen at each certificate renewal, or only once during the simp_le-lego-transition?

Only once. per account

> Adding a warning in release notes and to the description

This sounds like a good idea. Especially the remark that each `email` creates a new account... and that grouping multiple domains under the same `email` can help with this issue.
