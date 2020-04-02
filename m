From: "mredaelli" <mredaelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notmuch: extract optional dependencies
Date: Thu, 02 Apr 2020 08:19:48 +0000
Message-ID: <84008.c607695308@nixpkgs.nixlore.dev>
In-Reply-To: <84008@nixpkgs.nixlore.dev>
References: <84008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84008#issuecomment-607695308
X-GitHub-Login: mredaelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I believe the standard way of doing optional dependencies is to make them optional in the attrs (so `? null`).

I can do that for `ruby`, but `emacs` for some reason, AFAIK, is needed for the tests, even if you skip the emacs tests and even if it's compiled without emacs, so we can't make it null.

Do you see a way around that?

>  For `with-docs` i think using `withDocs` would be more canonical?

Absolutely. Will fix that.
