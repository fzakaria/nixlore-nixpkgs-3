From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NetworkManager overwriting /etc/resolv.conf when dns set to "unbound"
Date: Fri, 17 May 2019 21:11:01 +0000
Message-ID: <61645.c493600546@nixpkgs.nixlore.dev>
In-Reply-To: <61645@nixpkgs.nixlore.dev>
References: <61645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61645#issuecomment-493600546
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, we changed a number of settings re:networkmanager during the move to meson and version bump-- this in particular is what I was worried about when putting together this: https://github.com/NixOS/nixpkgs/pull/60904 .  I think we usually set the related values explicitly in configs we generate which is why it has gone unnoticed (I hadn't wrangled it down to a solid repro yet, actually, because of this and time/energy :)).

Anyway it seems quite likely we changed the behavior here.  I don't know what behavior we "want" but if no one else has any ideas it sounds like "do what we did before" is the favored solution :).

Let's not sit on this too long, please! Thanks for reporting!
