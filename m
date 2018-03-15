From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qtbase: force to use bash in glibc system() and popen() calls
Date: Thu, 15 Mar 2018 12:28:36 +0000
Message-ID: <37082.c373359314@nixpkgs.nixlore.dev>
In-Reply-To: <37082@nixpkgs.nixlore.dev>
References: <37082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37082#issuecomment-373359314
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:-1: from me. I don't think we should have an entirely new glibc just for this case. I'd be in favor of an effort to make glibc by default use sh from PATH or even hard-code bash (this presents some bootstrapping problems, but not insurmountable), I'd even implement that myself if we had the goahead, but as long as glibc is as it is we should simply patch misbehaving tools not to use `system` etc, or do some ld trickery to give them a patched version of `system` etc. without rebuilding all glibc.

And, FWIW, while the impurity here is in glibc this is also a qmake bug, as usages of `system` should not expect anything more than POSIX shell. So patches here would be reasonable to submit upstream.
