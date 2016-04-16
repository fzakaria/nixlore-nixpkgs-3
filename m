From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gtk: search immodules.cache in $NIX_PROFILE
Date: Sat, 16 Apr 2016 09:13:01 +0000
Message-ID: <14568.c210778877@nixpkgs.nixlore.dev>
In-Reply-To: <14568@nixpkgs.nixlore.dev>
References: <14568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14568#issuecomment-210778877
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you quote the portion you're referring to?

Sorry, the 6 comments starting from this [one](https://github.com/NixOS/nixpkgs/pull/14417#issuecomment-207020530).

> ...and broke pasystray. Backtrace shows that pasystray's GTK+3 loads UIM plugin for GTK+2 and gets SIGABRT later. We need to test and fix upgrade path for GTK+3 apps before merging this.
> 
> Wild guess -- maybe you use pasystray from nix-env without having it rebuilt? This patch would break all such software that uses old (unpatched) GTK+3.

---

> sudo clears the existing environment variables,

I see, that was something I was unaware of, thanks for explaining.
It is a fair concern. Right now I cannot think of a good way to address it. 
We can add a note in the manual explaining that when running gtk app as root the user should use `gksu` or `gksudo -k`.
