From: "nckx" <nckx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-control-center: depend on sound-theme-freedesktop
Date: Tue, 18 Aug 2015 20:47:43 +0000
Message-ID: <9308.c132346248@nixpkgs.nixlore.dev>
In-Reply-To: <9308@nixpkgs.nixlore.dev>
References: <9308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9308#issuecomment-132346248
X-GitHub-Login: nckx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review! I didn't have much time this evening but I _think_ I've been able to find the bug.

It's a purity problem, but not where I was looking for it - and I completely missed it. `gnome-shell` pulls `gnome-control-center` into its closure, but never uses full store paths when actually calling it. Instead of the system profile's desktop launching the system profile's `gnome-control-center` like I expected, it was calling an older (unpatched) version in my user profile.

So, ironically (and if I am in fact correct), the problem seems to be not hard-coding _enough_ in `gnome-shell`...
