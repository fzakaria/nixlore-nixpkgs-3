From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Taffybar/Haskell GI packages broken
Date: Tue, 06 Oct 2020 01:00:33 +0000
Message-ID: <63500.c703968484@nixpkgs.nixlore.dev>
In-Reply-To: <63500@nixpkgs.nixlore.dev>
References: <63500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63500#issuecomment-703968484
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@barryfm 

> Although stackage lts-16.xx is still on the old haskell-gi setup, the newer nightly builds use haskell-gi-0.24.5

We had to make this change because nixpkgs started packaging a newer `pango`, so it was the only way to get our `haskell-gi` packages working again: https://github.com/NixOS/nixpkgs/pull/95434

> The `gi-gtkx11.3.0.10" could be included in place of the gi-gtkx11_4_0_2 version which is dependent on gtk4. Is anyone experimenting with that here?

That sounds like a good idea to me, and it goes along with the similar override for `gi-gdkx11`.  Please feel free to send a PR implementing this.
