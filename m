From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Allow access to /dev/net/tun inside containers (port to 16.09)
Date: Sat, 22 Oct 2016 11:59:06 +0000
Message-ID: <19523.c255524364@nixpkgs.nixlore.dev>
In-Reply-To: <19523@nixpkgs.nixlore.dev>
References: <19523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19523#issuecomment-255524364
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@grahamc Actually, I'm the person who requested this PR. I have openVPN in containers in production on nixos-16.03

I guess the regression was introduced by https://github.com/NixOS/nixpkgs/commit/fd5bbdb4363cbd2935b0d5a37c4e7355f45e61a4, which ended up in 16.09

Some guys fixed that by introducing "an ability" to enable openvpn back (which is this PR about). In some sense the fix introduces new features, I agree here, but `enableTun = true;` fixes regression.

To be pedantic, this should be in release notes too. But I guess those little people affected can google the problem.
