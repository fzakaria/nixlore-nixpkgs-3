From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plasma5: improve kbuildsycoca activation script
Date: Mon, 01 Oct 2018 09:42:54 +0000
Message-ID: <45290.c425848083@nixpkgs.nixlore.dev>
In-Reply-To: <45290@nixpkgs.nixlore.dev>
References: <45290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45290#issuecomment-425848083
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So the issue with activation scripts is that they run pretty early during boot (ref the issue above) so we really shouldn't be doing ```su $USER``` as part of that for a range of reasons:

 - $HOME is not necessarily ready yet (dm-crypt, /home on nfs)
 - we only process the nixos defined users. Those in LDAP are left out
 - some of the things we run (such as kbuildsycoca) will try to open a connection to the X server

A system level service will not know about the individual user variables (such as ```$DISPLAY```) but one way we *might* be able to deal with this is to use path activation.

Let's say the activation script (which runs as root) was to do something like this:

``` sh
for d in /run/user/* ; do
  touch $d/activate
done
```

That would work for all currently logged on users, regardless of where they came from.

And we then have an ```activate.path``` like this (for users, not system):

``` ini
[Unit]
Description = Trigger user specific activation script

[Path]
PathChanged = %t/activate
Unit = nixos-activation.service
```

And the corresponding service:

``` ini
[Unit]
Description = User specific activation script

[Service]
Type = oneshot
ExecStart = full_path_of_the_script_that_does_the_magic
```

All of this is completely untested but I wanted to throw the idea out there.

Comments?
