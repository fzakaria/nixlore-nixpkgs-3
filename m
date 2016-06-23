From: "mpscholten" <mpscholten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iTerm2: 2.1.4 -> 3.0.2 and refactoring
Date: Thu, 23 Jun 2016 16:06:01 +0000
Message-ID: <16459.c228099373@nixpkgs.nixlore.dev>
In-Reply-To: <16459@nixpkgs.nixlore.dev>
References: <16459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16459#issuecomment-228099373
X-GitHub-Login: mpscholten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`xcodewrapper` is not a global package, thus it's not possible. We could take the `xcodewrapper` nix expression and make a new `xcode` package[0]. Then `iterm2` could just depend on `xcode`.

[0] I would not call it `xcodewrapper` because the fact that it's just a wrapper is an implementation detail. The `iterm2` package does not care that it gets an `xcode` wrapper because there are no visible differences.
