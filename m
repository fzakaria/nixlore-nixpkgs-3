From: "woehr" <woehr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add crosstool-ng package
Date: Wed, 08 Apr 2015 15:37:35 +0000
Message-ID: <6952.c90953529@nixpkgs.nixlore.dev>
In-Reply-To: <6952@nixpkgs.nixlore.dev>
References: <6952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6952#issuecomment-90953529
X-GitHub-Login: woehr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not convinced that prefixing PATH is best. It's a subjective point, but running ct-ng such that the user environment can't affect ct-ng builds seems beneficial to me. Sure, a user would have to override the derivation if it's missing something, but I think we've already accounted for most external dependencies ct-ng needs such that in the common case an override won't be necessary.
