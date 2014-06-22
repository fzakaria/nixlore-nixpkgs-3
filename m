From: "third3ye" <third3ye@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Getting more developers to contribute to Nixpkgs documentation
Date: Sun, 22 Jun 2014 18:27:22 +0000
Message-ID: <1960.c46788628@nixpkgs.nixlore.dev>
In-Reply-To: <1960@nixpkgs.nixlore.dev>
References: <1960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1960#issuecomment-46788628
X-GitHub-Login: third3ye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Me and _deepfire have been getting gitit and git to work and they both work together perfectly. Git users can commit & clone and web users can add & edit. There is however one problem in way of implementation. Gitit generates a user password file called `gitit-users`, which is structured thusly:
```
[("user",User {uUsername = "user", uPassword = Password {pSalt = "...", pHashed = "..."}, uEmail = "user@email.com"})
,("anotherUser",User {uUsername = "anotherUser", uPassword = Password {pSalt = "...", pHashed = "..."}, uEmail = "anotheruser@email.com"})
```
I'm told by _deepfire that happstack calls the `authUser` mechanism to generate and parse the user files. So how does one make getting access to the git mechanisms as easy as registering on the gitit instance or possibly via git-shell in interactive mode, and then having access to both as one approach is made (to keep a consistent user database)?

I'm going to ask the lead developer of gitit if there is any plans to add ssh keys to the user registration, as right now me and _deepfire are at a stand still, since authentication is a pretty big deal. Alternatively the whole thing is written in Haskell and can be used as a library. If someone who actually works with the git repos for nixos (who knows procedure) could suggest the best way of setting up user authentication between gitit and git (sshd) we could get this experiment back on wheels again.

That URL again:
http://dreamsindigital.net
(Request ssh account for git access, if you want to test it out)
