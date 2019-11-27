From: "Qubasa" <Qubasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Firefox with extensions and global config
Date: Wed, 27 Nov 2019 21:53:00 +0000
Message-ID: <74297.c559263220@nixpkgs.nixlore.dev>
In-Reply-To: <74297@nixpkgs.nixlore.dev>
References: <74297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74297#issuecomment-559263220
X-GitHub-Login: Qubasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The Firefox wrapper is reaching a point where we should probably have tests for it. Otherwise this looks great but I do not think anyone is happily maintaining this without some supportive tests for (each of?) the features.
> 

I agree having tests for it is probably a good idea. Sadly I don't have the time and resources to do that but maybe someone else?
I also thought about nicely asking Mozilla  to update the userPref.json attributes, as they do provide the wrapper and firefox package for Nixos and have the most in depth knowledge about it (of course)

> Also did you solve the uninstall of firefox extensions? Previous attempts always fell short on that and I do not feel like adding support for adding but not removing plugins.

Yes this does remove the addons! Because here we work with the enterprise whitelist for extensions. If the extension is not whitelisted then it will automatically be removed from every profile
