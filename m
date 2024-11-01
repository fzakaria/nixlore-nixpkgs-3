From: "jaredmontoya" <jaredmontoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Some packages do not use absolute gapplication path in desktop files
Date: Fri, 01 Nov 2024 17:32:29 +0000
Message-ID: <53111.c2452290903@nixpkgs.nixlore.dev>
In-Reply-To: <53111@nixpkgs.nixlore.dev>
References: <53111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53111#issuecomment-2452290903
X-GitHub-Login: jaredmontoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `gnome-maps` package in nixpkgs as it is now is IMPURE because it's .desktop file relies on `gapplication` which is not guaranteed to be present.

I am not a gnome maintainer so I don't know what is the best way to solve this problem, If I knew what to do(that will be merged) I would have already submitted a PR. But as I can see, there was no progress on this issue for a long time so I might as well do it myself rather than wait for years until someone else fixes this.

The only solutions that come to my mind are:
- replacing the `Exec=gapplication launch org.gnome.Maps %U` portion of the .desktop file with something like this:
 ```nix
 ''Exec=${lib.getExe' glib "gapplication"} launch org.gnome.Maps %U''
 ```
 - or completely abolishing `gapplication` and just starting the program normally which might not be ideal because I don't even know what `gapplication` is and why it's used to start things.
 
 @NixOS/gnome @JohnRTitor Do you think any of these is an acceptable solution?
