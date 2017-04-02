From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: Steam openssl fix
Date: Sun, 02 Apr 2017 18:40:46 +0000
Message-ID: <23034.c291005754@nixpkgs.nixlore.dev>
In-Reply-To: <23034@nixpkgs.nixlore.dev>
References: <23034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23034#issuecomment-291005754
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just had a steam client update, so I thought I'd test it again without the LD_PRELOAD hack, and it now seems to be working fine with mesa.  It looks like since mesa 17, they have a built-in sha1 implementation, and no longer use openssl (or libnettle, etc).

@abbradar we should probably remove the openssl dependency from mesa, but I'm thinking that should go into staging?

So this change now simply reverts the openssl hacks used to get steam working with mesa.

@baracoder @tjg1 @FRidh if any of you get a chance to test this, it would be appreciated.  I've tested:

- Factorio
- Broforce
- The Talos Principle
- TF2 * no longer crashes, but I don't get a window (possibly a problem with XMonad?)
