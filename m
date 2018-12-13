From: "ottidmes" <ottidmes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Make pkgs.nixos and pkgs.nixosTest pure wrt NIXOS_EXTRA_MODULE_PATH
Date: Thu, 13 Dec 2018 23:56:15 +0000
Message-ID: <51852.c447164239@nixpkgs.nixlore.dev>
In-Reply-To: <51852@nixpkgs.nixlore.dev>
References: <51852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51852#issuecomment-447164239
X-GitHub-Login: ottidmes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I completely agree with the reason for these changes, namely that you should be able to make your builds completely pure and that the choice should not be between impure and less impure, rather it should be between pure and impure. I do have two points of feedback though:

1. Ideally we should have pure by default and only add impurities explicitly, while these changes make it from always potentially impure to potentially impure by default, so an improvement, but still not what we should aim for. That does not mean that I am against merging these changes, because it is still an improvement in the meantime.

2. From checking your changes, it seems like you got it covered, but just in case I will ask: is the original use case for adding this environment variable still covered? [The ability to change _every_ NixOS evaluation externally with the use of an environment variable.](https://github.com/NixOS/nixpkgs/commit/73f18fd42f6d266f586c4b80b596a0f761a904df#diff-e29cca50467118cb72b2d2c8f97cd7ca) With the exception of the NixOS packages not run through `impure.nix`, but that is a good thing and does not break the use case.
