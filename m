From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: okular: missing gschemas
Date: Sat, 04 Mar 2017 16:08:39 +0000
Message-ID: <23474.c284160995@nixpkgs.nixlore.dev>
In-Reply-To: <23474@nixpkgs.nixlore.dev>
References: <23474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23474#issuecomment-284160995
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, all Qt applications will have this problem. Qt 5 already depends on GTK 3, so I think it would be fine to extend `makeQtWrapper` to depend on it also.

Related: we really *really* need an extensible interface for `wrapProgram` in Nixpkgs. To implement this, I will have to copy `wrapGAppsHook` into `makeQtWrapper`. We can't have both run because that will just stack wrappers on top of wrappers...
