From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome3 not found when upgrading from 18.03 to 18.09
Date: Tue, 18 Sep 2018 11:40:29 +0000
Message-ID: <46818.c422359931@nixpkgs.nixlore.dev>
In-Reply-To: <46818@nixpkgs.nixlore.dev>
References: <46818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46818#issuecomment-422359931
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GDM ignores `desktopManager.default` at the moment btw. Fixing this might be doable, but would probably involve quite a bit of work. Warning about this would be good, but I don't think it's easy to check if `desktopManager.default` have been explicitly set by the user.

So for now it's better to not specify `desktopManager.default` when using GDM, that should remove the warning. GDM will pick the gnome sesssion by default I believe and will definitely remember your last session choice.
