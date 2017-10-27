From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE Wayland session uses llvmpipe for OpenGL, not hardware acceleration
Date: Fri, 27 Oct 2017 08:00:22 +0000
Message-ID: <30649.c339901557@nixpkgs.nixlore.dev>
In-Reply-To: <30649@nixpkgs.nixlore.dev>
References: <30649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30649#issuecomment-339901557
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Running glxinfo reveals that they are using llvmpipe. 
> (This might just be an XWayland thing, but I'm not sure.) 

It is XWayland thing. Should be fixed by https://github.com/NixOS/nixpkgs/pull/30828

To test what KDE itself uses, do the following: "open KRunner, enter “KWin”, select KWin Debug Console, switch to OpenGL tab"
