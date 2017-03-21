From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emby: DLNA components fail to start/run
Date: Tue, 21 Mar 2017 16:44:00 +0000
Message-ID: <24093.c288140754@nixpkgs.nixlore.dev>
In-Reply-To: <24093@nixpkgs.nixlore.dev>
References: <24093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24093#issuecomment-288140754
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the confirmation and information.  My investigation efforts suggested it was an Emby-on-Linux thing as well.

Here's the source from Emby around where the exception is thrown:

https://github.com/MediaBrowser/Emby/blob/6b52b8268148778bf6844f61d89bca37ccf547ef/Emby.Common.Implementations/Net/SocketFactory.cs#L157

I'm a mono noob so I'm not in a position to debug this properly but this might be an instance of:

https://bugzilla.xamarin.com/show_bug.cgi?id=36941

Which basically suggests that the way they set the MulticastTimeToLive socket option doesn't work on Linux (which AFAICT seems to be a mono bug but what do I know), and may be fixed with the suggested workaround (?).

**EDIT**: I've tracked down the problem a bit more, commented on the linked upstream bug.. let's see what they have to say :)
