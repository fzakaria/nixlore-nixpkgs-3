From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services/spacecookie: init
Date: Tue, 10 Dec 2019 19:09:12 +0000
Message-ID: <75103.c564185344@nixpkgs.nixlore.dev>
In-Reply-To: <75103@nixpkgs.nixlore.dev>
References: <75103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75103#issuecomment-564185344
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sternenseemann how does the service in the currently released version behave if started with this module?
Could you add a nixos test? This would allow to verify it keeps working, too.

You can definitely set `User=` and `Group=` with `DynamicUser=yes`. I don't really get what you mean by whether it's possible to use `DynamicUser` in combination with sockets - we're talking about a `bind()` here, not a file socket - so the user "owning the socket" shouldn't matter, if it has the capabilities to do the bind.
