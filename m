From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libc is broken
Date: Fri, 14 Dec 2018 16:06:45 +0000
Message-ID: <51939.c447370446@nixpkgs.nixlore.dev>
In-Reply-To: <51939@nixpkgs.nixlore.dev>
References: <51939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51939#issuecomment-447370446
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

glibc maintains a very high level of binary compatibility, and incompatibilities (which may happen if run-time glibc is _older_ than build-time glibc) should not to be as ugly as segfaults &ndash; typically just missing symbols during load-time.

If you want to move this forward, I'd suggest trying to get more information, e.g. a (partial) stack trace or something.
