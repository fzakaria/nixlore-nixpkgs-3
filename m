From: "samuelrivas" <samuelrivas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix color-theme-solarized
Date: Fri, 25 Oct 2019 18:46:06 +0000
Message-ID: <68768.c546468359@nixpkgs.nixlore.dev>
In-Reply-To: <68768@nixpkgs.nixlore.dev>
References: <68768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68768#issuecomment-546468359
X-GitHub-Login: samuelrivas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The way I use this is adding it to `emacsWithPackages` and then loading it like here:

https://github.com/samuelrivas/monorepo/blob/526fa7cb14b9d9f09112b3e28f238640ac53bdc8/src/elisp/emacs-config/src/emacs-config.el#L20

It is dirty, but this PR is just to preserve previous behaviour. The package broke because the new way of creating packages for melpa puts elisp code in `site-elisp/elpa/<package>` and this derivation was assuming that they would be in `site-elisp`.

I think there might be something wrong with the setup hook as it doesn't seem that elisp code is properly accessible even when you add the libraries as build dependencies, but I haven't had the time to dig into this to write a proper package for this color theme
