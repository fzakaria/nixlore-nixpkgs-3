From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: General fixupPhase patchShebangs strategy is in conflict with OS X (and BSD flavor) for wrapped interpreter
Date: Thu, 15 May 2014 18:46:24 +0000
Message-ID: <2146.c43249394@nixpkgs.nixlore.dev>
In-Reply-To: <2146@nixpkgs.nixlore.dev>
References: <2146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2146#issuecomment-43249394
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What about `${stdenv.shell} -c` instead of `/usr/bin/env`? That way we only add a "lighter" dependency than coreutils.

Of course, the change would only be done on platforms that need it.
