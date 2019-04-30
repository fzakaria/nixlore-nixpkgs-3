From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pantheon: unable to logout from session
Date: Tue, 30 Apr 2019 16:48:30 +0000
Message-ID: <60496.c488028088@nixpkgs.nixlore.dev>
In-Reply-To: <60496@nixpkgs.nixlore.dev>
References: <60496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60496#issuecomment-488028088
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By seeing `org.freedesktop.ScreenSaver was not provided by any .service files` I'm almost certain that `lightlocker` isn't running or crashed somehow.

And I can just quickly reproduce the locking issue by killing its daemon and trying to lock the session.
```
 GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name org.freedesktop.ScreenSaver was not provided by any .service files
```

For the issues with `suspend`, `shutdown`, and `restart`
```
GDBus.Error:org.freedesktop.DBus.Error.InteractiveAuthorizationRequired: Interactive authentication required.
```

means 

> Access to the requested operation is not permitted. However, it might be available after interactive authentication. This is usually returned by method calls supporting a framework for additional interactive authorization, when interactive authorization was not enabled with the sd_bus_message_set_allow_interactive_authorization(3) for the method call message.


usually it's because you need to be  `root`. Maybe something was inhibiting it?
