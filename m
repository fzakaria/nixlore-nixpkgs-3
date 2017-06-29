From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix systemd resolved nsswitch loading and clearly state NSS module's dependency on nscd
Date: Thu, 29 Jun 2017 16:02:42 +0000
Message-ID: <26967.c312013160@nixpkgs.nixlore.dev>
In-Reply-To: <26967@nixpkgs.nixlore.dev>
References: <26967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26967#issuecomment-312013160
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bjornfor Any idea for a good assertion? Failing an assertion would be nice, but just „if this option is used, assert nscd.enable = true;“ would currently mean all of nsswitch would always fail if nscd is disabled, because it is using this option itself when adding the systemd nss modules:

https://github.com/florianjacob/nixpkgs/blob/9495cef848ba41574983b7e2183bc16d646d42e7/nixos/modules/config/nsswitch.nix#L83

We could make that conditional on whether nscd is enabled, then. But then this still would not fail if a user enables `resolved` but disables `nscd`. It would guard nix module authors from using this option without nscd, though, which is better that not doing it.
