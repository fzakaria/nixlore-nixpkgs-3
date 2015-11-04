From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacsWithPackages without X dependencies
Date: Wed, 04 Nov 2015 07:53:26 +0000
Message-ID: <10811.c153624461@nixpkgs.nixlore.dev>
In-Reply-To: <10811@nixpkgs.nixlore.dev>
References: <10811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10811#issuecomment-153624461
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for your suggestions.  However, neither of them work:

a) emacsWithPackages.override { emacs = emacs24-nox; } installs emacs without X. However, as soon as I specify single emacs package, it pulls X dependencies, as described in the original report.

b) emacsNoxPackages = emacsPackagesGen emacs24-nox emacsNoxPackages does not work.  There is no emacsNoxPackages package.  I suppose you meant emacsNoxPackages = emacsPackagesGen emacs24-nox emacsPackages but that still pulls X dependencies.
