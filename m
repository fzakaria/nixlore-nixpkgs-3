From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibc 2.27 breaks locale support
Date: Wed, 30 May 2018 16:38:34 +0000
Message-ID: <38991.c393229946@nixpkgs.nixlore.dev>
In-Reply-To: <38991@nixpkgs.nixlore.dev>
References: <38991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38991#issuecomment-393229946
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran into this issue after updating to emacs 26: it uses glibc-2.27 but it doesn't install the matching glibc-locales. After manually installing that package and invoking emacs with `LOCALE_ARCHIVE` set to the matching path the error goes away.
Is this something that will be fixed on a general level (I'm not using NixOS by the way, just nixpkgs), or is this something that should be fixed by changing the emacs derivation?
