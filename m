From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Initial home contents
Date: Wed, 13 Jun 2018 20:45:16 +0000
Message-ID: <41858.c397080238@nixpkgs.nixlore.dev>
In-Reply-To: <41858@nixpkgs.nixlore.dev>
References: <41858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41858#issuecomment-397080238
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@emmanuelrosa Yes, that's what I was thinking as well. Is it possible to make files writable in `etc`? Most of the files are being symlinked afaik. That is often not what you want. On the other hand having writable files will not be very nice when combining with the one-shot service.

Also, this idea ties in with home-manager (https://github.com/rycee/home-manager) and nixuser (https://github.com/NixOS/nixpkgs/pull/9250). It's a bit messy since people cannot agree on a single solution it seems.

@tenten8401 It should now be fixed in the latest commit.
