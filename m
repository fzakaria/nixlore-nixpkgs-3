From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefox: wrapper: add libva to libs
Date: Wed, 29 Apr 2020 00:07:11 +0000
Message-ID: <81917.c620917291@nixpkgs.nixlore.dev>
In-Reply-To: <81917@nixpkgs.nixlore.dev>
References: <81917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81917#issuecomment-620917291
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, back to the original scope of this PR. I'll iterate on this, but I know this helps Nightly users, so let's go with this.

I can confirm both commits are needed. The older ffmpeg in the wrapper does NOT work, it doesn't even attempt to use va-api or libva.

Fortunately, this also means it's easy for Nightly users to test, since this only requires a change to the wrapper and won't need to rebuild Firefox.
