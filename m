From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rambox: allow user to disable tooltips
Date: Sat, 16 Dec 2017 18:57:14 +0000
Message-ID: <32741.c352203523@nixpkgs.nixlore.dev>
In-Reply-To: <32741@nixpkgs.nixlore.dev>
References: <32741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32741#issuecomment-352203523
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems unfair to deny the developer the chance to display their popup at least once to the new users, especially the donation popup.

I agree.

>  In general I have nothing against apps that display one popup on each startup (which was typical of shareware apps), and I would not want to disable this popup by default even if upstream admitted that they want to display it to every user on every startup. 

The problem here is that there is a way to disable popups in a shareware program: pay for it. In this case even users who have paid still get that popup on each launch. I don't think that's fair, because the expectation is that it will go away.

Also, using a service to show tooltips is inherently problematic: it means it can be remotely controlled at any time, and it might show information that we don't necessarily want to show to our users, like new version notifications.

Developer has already closed the issue with this request (saenzramiro/rambox#414), saying he'd look for an alternative. I agree that it might be morally questionable to disable tooltip.io, and I agree with @gnidorah that it would be easier to just leave it as it is by default.

Also, I don't use Rambox, I've only helped to package it, so I'm not affected either way :-)
