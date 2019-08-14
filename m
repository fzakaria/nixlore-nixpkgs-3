From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pantheon: unable to logout from session
Date: Wed, 14 Aug 2019 15:01:48 +0000
Message-ID: <60496.c521284522@nixpkgs.nixlore.dev>
In-Reply-To: <60496@nixpkgs.nixlore.dev>
References: <60496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60496#issuecomment-521284522
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>By seeing org.freedesktop.ScreenSaver was not provided by any .service files I'm almost certain that lightlocker isn't running or crashed somehow.

How can i check if it's running? Is it a service?

All systemd services are running except some "session-*.scope".

```
[root@ethmoid:~]# systemctl --failed
  UNIT              LOAD   ACTIVE SUB    DESCRIPTION                
● session-2.scope   loaded failed failed Session 2 of user davidak  
● session-c10.scope loaded failed failed Session c10 of user lightdm
● session-c11.scope loaded failed failed Session c11 of user lightdm
● session-c12.scope loaded failed failed Session c12 of user lightdm
● session-c13.scope loaded failed failed Session c13 of user lightdm
● session-c14.scope loaded failed failed Session c14 of user lightdm
● session-c15.scope loaded failed failed Session c15 of user lightdm
● session-c16.scope loaded failed failed Session c16 of user lightdm
● session-c17.scope loaded failed failed Session c17 of user lightdm
● session-c18.scope loaded failed failed Session c18 of user lightdm
● session-c2.scope  loaded failed failed Session c2 of user lightdm 
● session-c3.scope  loaded failed failed Session c3 of user lightdm 
● session-c4.scope  loaded failed failed Session c4 of user lightdm 
● session-c5.scope  loaded failed failed Session c5 of user lightdm 
● session-c7.scope  loaded failed failed Session c7 of user lightdm 
● session-c8.scope  loaded failed failed Session c8 of user lightdm 
● session-c9.scope  loaded failed failed Session c9 of user lightdm 
```

"session-9.scope" is active running. "Session 9 of user davidak"

I added a workaround i use now to the issue description.
