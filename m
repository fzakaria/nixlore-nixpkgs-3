From: "ndowens" <ndowens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] hdparm: 9.48 -> 9.51
Date: Thu, 30 Mar 2017 17:01:28 +0000
Message-ID: <24369.c290475171@nixpkgs.nixlore.dev>
In-Reply-To: <24369@nixpkgs.nixlore.dev>
References: <24369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24369#issuecomment-290475171
X-GitHub-Login: ndowens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Crap didn't notice will try to fix later today thanks

Sent from my iphone

On Mar 30, 2017, 12:00 PM -0500, Franz Pletz <notifications@github.com>, wrote:
>
> @fpletz requested changes on this pull request.
>
>
> In pkgs/os-specific/linux/hdparm/default.nix (https://github.com/NixOS/nixpkgs/pull/24369#discussion_r108980646):
>
> > }; - preBuild = '' - makeFlagsArray=(sbindir=$out/sbin manprefix=$out) - ''; + installPhase = '' + make DESTDIR=$out install
>
> You omitted manprefix here. This causes the manpages to be installed to $out/usr/share/man.
>
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub (https://github.com/NixOS/nixpkgs/pull/24369#pullrequestreview-30052130), or mute the thread (https://github.com/notifications/unsubscribe-auth/AAHL73bP-6g1FYQ1ICNdD18rIw-VcxOrks5rq9-hgaJpZM4MpqBf).
>
>
>
