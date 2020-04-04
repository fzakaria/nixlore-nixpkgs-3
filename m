From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notmuch: extract optional dependencies
Date: Sat, 04 Apr 2020 18:52:03 +0000
Message-ID: <84008.c609073098@nixpkgs.nixlore.dev>
In-Reply-To: <84008@nixpkgs.nixlore.dev>
References: <84008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84008#issuecomment-609073098
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>`notmuch-emacs-mua` is used as the handler for `mailto:` links when other applications want to spawn the user's mail client. This will need to be propagated to the user's environment if they're using the standard notmuch client (i.e. notmuch.el).

Thanks for the explaination!

So if we'd move `notmuch-emacs-mua` to a separate `emacs` output and add
some release notes explaining it now needs to be obtained from the
`notmuch.emacs` output, this should be fine.
