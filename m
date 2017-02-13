From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] test all postgresql versions, test server restart (#1735)
Date: Mon, 13 Feb 2017 22:27:29 +0000
Message-ID: <22655.r21632034@nixpkgs.nixlore.dev>
In-Reply-To: <22655@nixpkgs.nixlore.dev>
References: <22655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22655#pullrequestreview-21632034
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

(posting again since my previous comment became outdated)

I'm wondering: since the nodes in this test don't interact with each other it would be nicer if the individual tests would be executed in parallel. 

There already seems support for this. See the [callSubTests](https://github.com/NixOS/nixpkgs/blob/master/nixos/release.nix#L22) function and how it's used to [call](https://github.com/NixOS/nixpkgs/blob/master/nixos/release.nix#L220) [nixos/tests/boot.nix](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests/boot.nix) for example.

If you go with this more efficient approach I predict that your `testScript` will become simpler again because there won't be any need for the `${"$"}${p}->...` trickery.
