From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Don't let Qt require a minimum kernel of 3.17+ (even if we're building against headers satisfying that requirement)
Date: Wed, 16 May 2018 02:37:18 +0000
Message-ID: <40577.c389376276@nixpkgs.nixlore.dev>
In-Reply-To: <40577@nixpkgs.nixlore.dev>
References: <40577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40577#issuecomment-389376276
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Qt emits its own syscall wrapper and sets kernel version requirement (non-standard, glibc-only)

Right, that should be reported as a Qt bug. There is no reason to do anything like that, checking for `ENOSYS` is the way to handle this.

But yes, in the meantime, let's merge this.
