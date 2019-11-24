From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] emacs: Make the application bundle name configurable
Date: Sun, 24 Nov 2019 17:36:38 +0000
Message-ID: <71459.c557910366@nixpkgs.nixlore.dev>
In-Reply-To: <71459@nixpkgs.nixlore.dev>
References: <71459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71459#issuecomment-557910366
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jwiegley I rebased this PR and implemented my suggestion in https://github.com/adisbladis/nixpkgs/tree/emacs-app-bundle.
Could you see if this works for you?
It can be used in the following way:
`(emacsPackages.override { darwinAppName = "aoeu"; }).emacsWithPackages(epkgs: [ epkgs.webpaste ])`

With my change `appName` is not an attribute of the `emacs` derivation and hence you don't need to rebuild emacs, even with a custom bundle name.

If this works feel free to squash my commit with yours.

I also made a minor change renaming `appName` to `darwinAppName` to reflect that it's only applicable to a single platform.
