From: "stefano-m" <stefano-m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Awesome 4.3: beautiful.gtk is not supported
Date: Thu, 02 May 2019 22:23:32 +0000
Message-ID: <60538.c488853580@nixpkgs.nixlore.dev>
In-Reply-To: <60538@nixpkgs.nixlore.dev>
References: <60538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60538#issuecomment-488853580
X-GitHub-Login: stefano-m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> weird how could it shrink?

 ¯\_(ツ)_/¯ maybe it's got less dependencies built than the `gtk3-x11` one?

> You can use gappsWrapperArgs as described in the doc PR to add more options.

I see, I somehow missed that.

> Yeah, I am aware of that but other than hardcoding the typelibs like we do in GNOME Shell extensions, we do not have anything better at the moment. 

It seems that `makeWrapper` works OK (I am using this in an overlay on NixOS waiting for the patches to land in the stable channel):

https://github.com/NixOS/nixpkgs/issues/60229#issuecomment-488841377
https://github.com/stefano-m/nixpkgs/commit/8708123689798d076df0031571e6888495e83aa8
https://github.com/stefano-m/nixpkgs/commit/42351c50c08ce866cbc90ad52c263482533622b3

In the end, AwesomeWM should not need the whole of gtk, I think that gtk should be made optional so one can turn it on or off.

> See #60260 for deeper analysis.

Thanks, I did notice that and I'll keep an eye on it
