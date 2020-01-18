From: "anderslundstedt" <anderslundstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spotifyd: enable dbus features, fix playback issues
Date: Sat, 18 Jan 2020 19:30:39 +0000
Message-ID: <77853.c575931272@nixpkgs.nixlore.dev>
In-Reply-To: <77853@nixpkgs.nixlore.dev>
References: <77853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77853#issuecomment-575931272
X-GitHub-Login: anderslundstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > change is slightly bad for security
> 
> why would it be bad for security? I don't mind if we could get the other way to work, but I copied this from @colemickens's patch as that was the only way I could get it working.

I just thought that running spotifyd as a user service would be less secure than running it under a separate user. But I do not understand systemd very well so perhaps I am misunderstanding what "user service" entails.

> > I remember that the last attempt of adding the dbus features caused problems for spotifyd when X11 is not present
> 
> we could make it optional, but what's the point of spotifyd if there's no way of controlling it without the Spotify app? I guess if you're controlling it from your phone?

Yes, exactly—that is my use case. And indeed the dbus features still causes trouble:

```
Caught panic with message: Failed to initialize DBus connection: D-Bus error: Unable to autolaunch a dbus-daemon without a $DISPLAY for X11 (org.freedesktop.DBus.Error.NotSupported)
```
