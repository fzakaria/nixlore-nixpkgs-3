From: "nicknovitski" <nicknovitski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yarn: add yarnpkg binary to outputs and use nodejs dependency
Date: Sat, 17 Feb 2018 04:10:19 +0000
Message-ID: <35063.c366414838@nixpkgs.nixlore.dev>
In-Reply-To: <35063@nixpkgs.nixlore.dev>
References: <35063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35063#issuecomment-366414838
X-GitHub-Login: nicknovitski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I instead deleted the `yarn/default.nix` entirely and just aliased the attribute to `nodePackages.yarn`.  That fixed the problem for me.

Further motivation: I want to be able to usefully apply source patches to this package.  Unfortunately, yarn's tar.gz files both in npm and github releases are a concatenated "dist" built with their own gulp, webpack, and shell scripts.

I overrode the package to get the actual source, and the default build steps worked just fine.
