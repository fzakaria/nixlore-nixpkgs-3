From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Host lookup fails when using wins nss plugin.
Date: Sat, 11 Apr 2020 16:40:16 +0000
Message-ID: <43607.c612460952@nixpkgs.nixlore.dev>
In-Reply-To: <43607@nixpkgs.nixlore.dev>
References: <43607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43607#issuecomment-612460952
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That's probably expected and fine - thinking of non-local users, you probably can't get a listing of all users via that as well.

Nope. If `getent` finds the required library, it can list the users. Try this:
```
LD_LIBRARY_PATH=$(nix-build --no-out-link '<nixpkgs>' -A systemd)/lib getent passwd
# note that the empty test vm is missing any channels, you you either need to find that path some other way or run nix-channel --update
```
Which sort of isn't the point anyways. `getent` and therefore the relevant glibc calls, like `getaddrinfo` seem to not try to contact nscd, at all. Just run strace. It never attempts to open a socket connection to nscd.

![LD_LIBRARY_PATH set](https://user-images.githubusercontent.com/1229027/79049373-34cc8000-7c1b-11ea-9110-426049fb72d3.png)
vs.
![LD_LIBRARY_PATH not set](https://user-images.githubusercontent.com/1229027/79049389-4f9ef480-7c1b-11ea-9d99-e3834ead0c11.png)

The same example works for `samba/lib` in the `LD_LIBRARY_PATH` or `LD_PRELOAD`. You can absolutely list users, host and so on that way.
