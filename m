From: "kyren" <kyren@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: On NixOS 19.09, users cannot log into gnome wayland session via GDM if user shell is zsh
Date: Tue, 22 Oct 2019 18:24:36 +0000
Message-ID: <71688.c545091969@nixpkgs.nixlore.dev>
In-Reply-To: <71688@nixpkgs.nixlore.dev>
References: <71688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71688#issuecomment-545091969
X-GitHub-Login: kyren
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm able to reproduce this by setting the user shell to zsh without turning on programs.zsh.enable.

> On wayland gnome-session sources the entire environment via a login shell, but only does this if it can find the shell in /etc/shells, which programs.zsh.enable is responsible for.

Sure enough that fixes it!  Thank you so much for such a quick response!

It's kind of weird, but I must have had that issue in my config for about a year or so now, and this is the first symptom I've actually noticed.  It makes perfect sense though, I wonder if there have been other issues related to that this whole time...

> Somewhat off topic, but yeah, this really isn't ideal, but have become a lot better recently in nixos-unstable, primarily due to #68492 (there's basically been a lot of trouble getting gdm/gnome-session to source a clean environment from a shell). Not sure really sure if this is backportable or not tbh, though nixos-unstable is pretty stable and you get the newest gnome-shell too :).

Actually, I first discovered this issue today moving *to* stable nixos, in fact this issue (or at least this specific symptom of my configuration error) doesn't seem to manifest in unstable.  In any case, the slight statefulness of GDM in-between restarts is not so bad, it was only annoying really when trying to track down tihs issue.

Anyway, thanks for helping me track this down!
