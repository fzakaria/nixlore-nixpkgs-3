From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS python tests intermittently fail with Fatal Python error
Date: Fri, 22 May 2020 10:14:23 +0000
Message-ID: <86889.c632614280@nixpkgs.nixlore.dev>
In-Reply-To: <86889@nixpkgs.nixlore.dev>
References: <86889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86889#issuecomment-632614280
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli Your patch works well! It fixes a test that was failing consistently in a private code base. Could you make a PR?

nitpick: I noticed it's possible to do `logger.getLogger()` to get the root logger. Not sure if that's equal to `logger.getLogger("")` but at least for configuring the handler I think it's best to use `logger.getLogger()`. Maybe I don't know about some python conventions though :)
