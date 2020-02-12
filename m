From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.mailman-web: prevent error from crashing eval
Date: Wed, 12 Feb 2020 01:44:58 +0000
Message-ID: <79869.c584975688@nixpkgs.nixlore.dev>
In-Reply-To: <79869@nixpkgs.nixlore.dev>
References: <79869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79869#issuecomment-584975688
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

actually, I think I know, the if/else in the `web.nix` doesn't actually get touched during evaluation, but rather during instantiation, which is why it's breaking the eval.

I could be wrong
