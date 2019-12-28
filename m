From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GDM (Wayland) falls back to X if GNOME3 is not enabled
Date: Sat, 28 Dec 2019 23:07:21 +0000
Message-ID: <76169.c569458028@nixpkgs.nixlore.dev>
In-Reply-To: <76169@nixpkgs.nixlore.dev>
References: <76169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76169#issuecomment-569458028
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So with the bare minimum of services/icons we still get gnome session entries in GDM, which fails to launch. That's not really OK, so to solve this we have to options:

1. Use the bare minimum, and get GDM to not show the gnome session entries as @Elyhaka mentions [here](https://github.com/NixOS/nixpkgs/issues/76576#issuecomment-569422101)
2. Provide enough stuff for the gnome entries in GDM to launch.

Fixing nr. 1 seems simplest to me, and probably what users will expect. We just need to move the `gnome.desktop` etc. files to its own output. Then we'll have to sort out `systemd.packages` not handling duplicates (could of course build a common option in gnome3.nix, but ugh) :/ 

cc @jtojnar @worldofpeace, does that seem reasonable?
