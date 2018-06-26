From: "msteen" <msteen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pasystray: add libappindicator-gtk3 for appindicator support
Date: Tue, 26 Jun 2018 20:15:09 +0000
Message-ID: <42184.c400446870@nixpkgs.nixlore.dev>
In-Reply-To: <42184@nixpkgs.nixlore.dev>
References: <42184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42184#issuecomment-400446870
X-GitHub-Login: msteen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The libappindicator-gtk3 library was a dependency of one of the first nixpkgs I contributed. I based the dependencies on [the Arch Linux package](https://www.archlinux.org/packages/community/x86_64/libappindicator-gtk3/). If I check the PKGBUILD of the Arch Linux package I see they separate them in 4 packages: gtk2, gtk3, python2, and sharp (mono), so the nixpkg should probably also be redone like that.

So by all means remove those dependencies if they are not necessary. I am not exactly sure if it also builds the python and mono bindings right now, if it does, make sure that the packages that were using them also then import e.g. libappindicator-python2 (i.e. create respective packages for them if they are still needed). Unfortunately I am not using this package anymore, and am rather time constrained at the moment, so I cannot help out with this.
