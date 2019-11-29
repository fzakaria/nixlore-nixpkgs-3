From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Catboost
Date: Fri, 29 Nov 2019 09:49:08 +0000
Message-ID: <74395.c559729264@nixpkgs.nixlore.dev>
In-Reply-To: <74395@nixpkgs.nixlore.dev>
References: <74395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74395#issuecomment-559729264
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pashashocky - maybe it's easier if you create a work-in-progress pull request so other people can check? Two things that stand out are:

1. It looks like something is being downloaded during the build process. This won't work with sandboxing because there won't be a working network.
2. Nix builds should be isolated, i.e. access to `/home` should be rewritten to the local build directory, not `/home` (probably hardcoded somewhere in the build scripts).

Packaging for nix can be quite fiddly - I think [arrow-cpp](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/arrow-cpp/default.nix) might be a good example for fetching complex dependencies + build script patches.
