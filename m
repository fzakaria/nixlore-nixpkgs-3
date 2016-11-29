From: "johbo" <johbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fatal error: 'CoreFoundation/CFAttributedString.h' file not found
Date: Tue, 29 Nov 2016 22:46:32 +0000
Message-ID: <13778.c263725151@nixpkgs.nixlore.dev>
In-Reply-To: <13778@nixpkgs.nixlore.dev>
References: <13778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13778#issuecomment-263725151
X-GitHub-Login: johbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've seen this issue when trying to build pygtk against a gtk2 with the quartz backend enabled. Was able to workaround it by settings the following preBuild for pygtk:

```
 preBuild = ''
   export NIX_CFLAGS_COMPILE=" -ObjC -F${darwin.cf-private}/Library/Frameworks $NIX_CFLAGS_COMPILE"
 '';
```
The path was already in NIX_CFLAGS_COMPILE when I checked in nix-shell, it seems to me as if the position does matter and makes it work. I first tried out appending to NIX_CFLAGS_COMPILE and that did not change anything.

Thought it might be helpful, since this error looks very similar to what I saw.
