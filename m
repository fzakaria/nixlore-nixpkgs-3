From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ripasso-cursive: unstable-2019-08-27 -> 0.3.0
Date: Tue, 03 Dec 2019 15:06:52 +0000
Message-ID: <72188.c561208705@nixpkgs.nixlore.dev>
In-Reply-To: <72188@nixpkgs.nixlore.dev>
References: <72188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72188#issuecomment-561208705
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding the following to nix.conf fixed the nix-review problem on darwin, which was caused by sandboxing. Thx to #nix-darwin

https://gist.github.com/LnL7/1cfca66d17eba1f9936175926bf39de8
```
sandbox = true
extra-sandbox-paths = /System/Library/Frameworks /System/Library/PrivateFrameworks /usr/lib /private/tmp /private/var/tmp /usr/bin/env
```
On darwin:

Result of `nix-review pr 72188` [1](https://github.com/Mic92/nix-review)

  1 package were built:
- ripasso-cursive
