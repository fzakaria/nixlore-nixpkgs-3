From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE 5 applications are slow
Date: Thu, 22 Dec 2016 13:51:13 +0000
Message-ID: <21345.c268803450@nixpkgs.nixlore.dev>
In-Reply-To: <21345@nixpkgs.nixlore.dev>
References: <21345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21345#issuecomment-268803450
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe do it like this:

* `kde5.foobar` -- application `foobar` which is defined as: `foobar = wrapPackage (callPackage ./foobar.nix { });`;
* `wrapPackage` adds passthrough attribute `unwrapped`;
* `withPackages` takes a list of wrapped packages and re-wraps their `unwrapped` versions in a one big environment.

This way everybody can use `kde5.foobar` and those who want more optimized approach can throw it with other packages into `withPackages` and it will do the right thing.
