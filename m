From: "avnik" <avnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix rmilter socket path, add deprecation notice
Date: Mon, 24 Sep 2018 00:28:56 +0000
Message-ID: <47180.c423859366@nixpkgs.nixlore.dev>
In-Reply-To: <47180@nixpkgs.nixlore.dev>
References: <47180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47180#issuecomment-423859366
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Sun, Sep 23, 2018 at 05:15:56PM -0700, Jörg Thalheim wrote:

> If you are going to remove rmilter before the 19.03 release, we should backport both commits right?
> 

Thats plan.

If you suggest a slower upgrade path, we can backport only first commit
(with socket path bugfix), announce deprecation in post 18.09, and
remove it right after 19.03 branch.

But rmilter itself was added only as requirement to operate rspamd (0.6
was unable operate as milter directly, but 0.7+ can, and rmilter can be
avoided). So I suggest to all users switch to builtin rspamd's milter.
