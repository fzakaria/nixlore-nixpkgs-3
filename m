From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib: File generators from Nix Expressions
Date: Thu, 17 Nov 2016 22:41:59 +0000
Message-ID: <20507.c261393194@nixpkgs.nixlore.dev>
In-Reply-To: <20507@nixpkgs.nixlore.dev>
References: <20507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20507#issuecomment-261393194
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We do something similar to this a lot in xcbuild to generate .plist files:

``` sh
plutil -convert xml1 -o Info.plist ${writeText "Info.plist" (builtins.toJSON Info)}
```

It would probably be a good idea to implement as a generator in the future.
