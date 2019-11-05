From: "deadloko" <deadloko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtcreator 4.9.1 -> 4.10.0
Date: Tue, 05 Nov 2019 16:35:14 +0000
Message-ID: <70573.c549902021@nixpkgs.nixlore.dev>
In-Reply-To: <70573@nixpkgs.nixlore.dev>
References: <70573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70573#issuecomment-549902021
X-GitHub-Login: deadloko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I can confirm that the 0002-Dont-remove-clang-header-paths.patch indeed fixes the code completion, but I don't know why. I also would like to point out that Archlinux uses stock clang[1] and compiles clazy plugin separately[2] and they don't need this patch. I think we should be looking to do the same and get rid of this `withClangPlugins` option, which, in my opinion, is not very useful.
> 
> [1] https://git.archlinux.org/svntogit/packages.git/tree/trunk/PKGBUILD?h=packages/qtcreator
> [2] https://git.archlinux.org/svntogit/packages.git/tree/trunk/PKGBUILD?h=packages/clazy

I don't have archlinux installed, so i can't confirm if they have code model working. To get rid of clang fork i see a need for multiple mr's:
1) Add nix expression for clazy, as there is none now.
2) Try to build qtcreator with stock clang, last time i've tried this there was problems even with clang-format plugin. 

As of `withClangPlugins` initial though for this was - to let people that want new qtcreator version asap, but don't have time to inspect why clang plugins won't build and don't need code model, to build qtcreator without any clang dependencies. 

tl;dr changes needed to get rid of clang fork will take time and multiple mr's, for now, in my opinion, it's ok to merge this changes.
