From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnupg: Default gnupg1compat to gnupg21 and pin git-annex
Date: Fri, 07 Nov 2014 22:59:08 +0000
Message-ID: <4878.c62228153@nixpkgs.nixlore.dev>
In-Reply-To: <4878@nixpkgs.nixlore.dev>
References: <4878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4878#issuecomment-62228153
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This won't work, because git-annex doesn't remember the path to `gpg`; it will use whatever people have in $PATH. With this patch, the test suite will succeed, but then the tool will fail later during normal usage.

I'd rather not update `gpg1compat` to gnupg 2.1 until we've understood what exactly causes the breakage. Clearly something _did_ change between 2.0 and 2.1, but we don't know what it is.
