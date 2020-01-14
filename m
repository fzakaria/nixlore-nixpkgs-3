From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Jack Audio does not present any valid output devices
Date: Tue, 14 Jan 2020 02:26:19 +0000
Message-ID: <74742.c573969223@nixpkgs.nixlore.dev>
In-Reply-To: <74742@nixpkgs.nixlore.dev>
References: <74742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74742#issuecomment-573969223
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, I ~~disabled~~ (Edit: correction: stopped) the system level jack and jack-session service and the user level pulseaudio service (you have to stop the pulseaudio.socket service to stop it from constantly getting reactivated), I just used qjackctl to start the jack service, and pulseaudio --start to start pulseaudio. 

There may be some other things that need to be done, because I also ran the usual pactl commands earlier.

So basically I started everything "manually" in the context of my user and hoped it would work, and it did. So it's still not running in realtime mode if you need that.

At some point I'll maybe set aside time and try to figure out what is actually going on here, until then...
