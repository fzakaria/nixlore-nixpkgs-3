From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacs25pre test suite failures
Date: Mon, 04 Apr 2016 09:49:59 +0000
Message-ID: <13573.c205218267@nixpkgs.nixlore.dev>
In-Reply-To: <13573@nixpkgs.nixlore.dev>
References: <13573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13573#issuecomment-205218267
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's quite possible that tramp-related tests fail because there is no proper networking support in the build chroot, i.e. it's not possible to resolve host names or service names. Another source of trouble could be the lack of an UTF-8 capable locale in our default build environment.

Anyhow, it would be really good to report those errors upstream to make sure that the next Emacs release has them fixed in one way or another.
