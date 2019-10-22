From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: On NixOS 19.09, users cannot log into gnome wayland session via GDM if user shell is zsh
Date: Tue, 22 Oct 2019 18:35:10 +0000
Message-ID: <71688.c545096092@nixpkgs.nixlore.dev>
In-Reply-To: <71688@nixpkgs.nixlore.dev>
References: <71688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71688#issuecomment-545096092
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should probably warn users about their shell not being in `/etc/shells`

> Actually, I first discovered this issue today moving to stable nixos, in fact this issue (or at least this specific symptom of my configuration error) doesn't seem to manifest in unstable. In any case, the slight statefulness of GDM in-between restarts is not so bad, it was only annoying really when trying to track down tihs issue.

Yep, the improvements I mentioned in nixos-unstable means we no longer are dependent on getting getting the environment from a shell. So the issue you ran into with 19.09 should indeed not happen on unstable :)
