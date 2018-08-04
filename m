From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Investigate using upstream desktop session files
Date: Sat, 04 Aug 2018 13:13:38 +0000
Message-ID: <39871.c410448677@nixpkgs.nixlore.dev>
In-Reply-To: <39871@nixpkgs.nixlore.dev>
References: <39871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39871#issuecomment-410448677
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, think I've figured out the problem.

`gnome-session` attempts to run a login shell when the session type is wayland: https://gitlab.gnome.org/GNOME/gnome-session/blob/master/gnome-session/gnome-session.in#L3.

- If it's running without a functional environment it fails to execute the login shell as it can't find eg. `grep` in the PATH. Ignoring the login shell happens to result in a working wayland session.

- If we supply `gnome-session` with a basic `$PATH` it will run our login shell successfully, sourcing `/etc/profile`. `gnome-session` is wrapped with its own `share/` directory in `XDG_DATA_DIRS`, but `/etc/profile` resets it. Adding `${pkgs.gnome3.gnome-session}/share` to `XDG_DATA_DIRS` in eg. `gnome3.nix` fixes the problem.

I think the underlying issue was that `gnome-session` was unable to find its `gnome.session` file resulting in a botched session.

![image](https://user-images.githubusercontent.com/71978/43676820-71b5d812-97f8-11e8-81b7-cc8bd217fdac.png)
