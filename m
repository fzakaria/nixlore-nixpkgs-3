From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Glibc with shell
Date: Thu, 20 Nov 2014 12:44:51 +0000
Message-ID: <4998.c63802423@nixpkgs.nixlore.dev>
In-Reply-To: <4998@nixpkgs.nixlore.dev>
References: <4998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4998#issuecomment-63802423
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra: the dependency here is naturally cyclic. Allowing cycles in outputs is probably not worth the complications, so either we use different versions, or we use some out-of-store/impure overrides/symlinks (like `/bin/sh`), or we collapse the cycle into a single output.

Usually the impure bash doesn't cause any problems, but I like it less than adding a single `bin/bash` file to glibc.
