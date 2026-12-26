From: "kybe236" <kybe236@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mupdf: 1.28.5 -> 1.28.7, fix libclang 22+ compatibility
Date: Sat, 26 Dec 2026 21:11:43 +0000
Message-ID: <607703.c8103376743@nixpkgs.nixlore.dev>
In-Reply-To: <607703@nixpkgs.nixlore.dev>
References: <607703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607703#issuecomment-8103376743
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261226211143.pjQaC0KtxIH9Xnj7RM6ZFDeubYT_HcFEoLw6I-J5yss@z>

All failures look like they already existed before this PR.

And pymupdf fails for python315 due too `DeprecationWarning: 'typing.ByteString' and 'collections.abc.ByteString' are deprecated and slated for removal in Python 3.17` causing tests to fail with -Werror.
