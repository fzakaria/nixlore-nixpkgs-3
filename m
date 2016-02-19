From: "tera-torn" <tera-torn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: passwd root - installs password hash into world-readable /etc/passwd
Date: Fri, 19 Feb 2016 16:51:43 +0000
Message-ID: <13079.c186300104@nixpkgs.nixlore.dev>
In-Reply-To: <13079@nixpkgs.nixlore.dev>
References: <13079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13079#issuecomment-186300104
X-GitHub-Login: tera-torn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Documentation is no excuse for bad security features that are too easy to screw up. I'm not the first person to have done this nor will I be the last.

Excuse me, I did not characterize it as a nightmare. I said it was a bug (which it is or isn't depending on your perspective); and I said it was a security feature that is too easy to screw up.

It's very bad to have hashes stored in /etc/passwd on a multi-user system; the fact that /etc/shadow exists and is universally recommended in strong terms is indicative of this. Also, most user passwords are weak and most KDFs are also weak by modern standards. I haven't bothered investigating which KDF nixos is using by default since it is neither here nor there - if you have the feature, then support it, and support making it difficult to screw up. That's my opinion - and no I won't close the bug, I'll file it again against other linux distros and other unix distros. If nixos people want to close it that is their prerogative.
