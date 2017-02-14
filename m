From: "SuprDewd" <SuprDewd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keybase-gui: init at 20170209.17b641d
Date: Tue, 14 Feb 2017 12:53:17 +0000
Message-ID: <22777.c279699558@nixpkgs.nixlore.dev>
In-Reply-To: <22777@nixpkgs.nixlore.dev>
References: <22777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22777#issuecomment-279699558
X-GitHub-Login: SuprDewd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested and works great for me.

Is there anything we can/should do to make it more clear what needs to be running before you can use `keybase-gui`? That is, to be even more specific than in your comment above, you need to run (as the current user):
~~~bash
$ keybase ctl start
$ kbfsfuse /keybase
~~~
(Some `keybase` commands automatically start the server, so the first command may not be required.)

I don't know what the Nixpkgs convention for stuff like this is, but I can think of three options:
1. Leave it be, and assume that the user knows what (s)he's doing and/or knows how to use Google.
2. Write about this in the documentation. (Don't really know what that means after "Move the Wiki!" started.)
3. Make a wrapper for `keybase-gui` that
    -  checks that `/keybase/public` exists,
    - checks that `/run/user/$(id -u)/keybase/keybased.sock` exists, and
    - reports an informative error message if either of the checks fail.
