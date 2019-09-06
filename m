From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/desktop-managers/xterm: Disable by default
Date: Fri, 06 Sep 2019 15:49:21 +0000
Message-ID: <67355.c528909021@nixpkgs.nixlore.dev>
In-Reply-To: <67355@nixpkgs.nixlore.dev>
References: <67355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67355#issuecomment-528909021
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Right, I think I understand that any wrapped session will end up using ~/.xsession when it exists.

Correct, and in some cases it can be an "impurity" that causes issues for some users of nixos and our declarative nature. Though that's how an xsession wrapper should be like.


> But the implementation could be the same or about the same as the xterm desktopManager. The main difference I can see that would be helpful is launching the terminal or another dialog explaining that ~/.xession should exist when using that session type.
>
> This only ends up being a coat of sugar around the existing infra. Though it ends up being helpful in signalling "I want to use my home directory's ~/.xsession". That is, rather than defining the xsession commands at the system level.

Do you mean an option which the semantics are that it's for "hey 👋️, I just want to use a ~/.xsession".
(does this mean default the wrapper doesn't exec this?)

Perhaps @rycee has an opinion? As noted @srhb said it's common for those users, and I do like drawing from home-manager as an interesting almost experimental module system/UI.
