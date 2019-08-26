From: "bcardiff" <bcardiff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] crystal: init at 0.29.0
Date: Mon, 26 Aug 2019 12:51:44 +0000
Message-ID: <63725.c524847984@nixpkgs.nixlore.dev>
In-Reply-To: <63725@nixpkgs.nixlore.dev>
References: <63725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63725#issuecomment-524847984
X-GitHub-Login: bcardiff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the clarifications and porting crystal to nixpkgs.

> >   That is how Crystal releases works. That is the rule that should
> >   be followed since the compiler is bootstrapped.
>
> Is it an issue that we don't do it that way?

It's not necessarily an issue. From the comments, it sounded to me like there was some research on which compiler should be used. It seems like a trial an error procedure is made to check if a bump is needed.

As long as the compiler specs passes and the std passes with the new compiler then the behavior should be good enough. Ideally, the progress of the compiler should be guaranteed (ie: the new compiler can build itself again).
