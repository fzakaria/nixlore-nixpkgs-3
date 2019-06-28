From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Dropbox doesn't use a hash to verify its installer download
Date: Fri, 28 Jun 2019 08:54:16 +0000
Message-ID: <62108.c506658719@nixpkgs.nixlore.dev>
In-Reply-To: <62108@nixpkgs.nixlore.dev>
References: <62108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62108#issuecomment-506658719
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The sha256 doesn't really buy us anything in this case.

1. We're fetching via https so we're sure that we are getting it from the owner of the dropbox.com domain
2. It's closed source so we have no way of verifying if this is "proper" or not.

It simply adds to the maintenance burden for no gain.
