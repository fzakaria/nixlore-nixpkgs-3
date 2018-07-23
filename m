From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Upstream sessions
Date: Mon, 23 Jul 2018 11:31:14 +0000
Message-ID: <43992.c407026495@nixpkgs.nixlore.dev>
In-Reply-To: <43992@nixpkgs.nixlore.dev>
References: <43992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43992#issuecomment-407026495
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems like good start :)

Did a little testing (with gdm):

#### ~Login~

Disregard, had a bad `.xprofile` that crashed the session.

~1. Tested in a VM without password, which worked as expected~
~2. Tested on hardware with my regular user and couldn't log in~

~I'm getting this in the log:~
```
juli 23 13:10:16 x1 gdm-password][4245]: gkr-pam: no password is available for user
```

~Not sure how to reproduce in a VM as the user.password option is ignored for some reason.~

#### GPaste

Gnome-control-center can't find the necessary gpaste schema, so it crashes:

1. Started Gnome Shell in a VM (passwordless user) with `services.gnome3.gpaste.enabled = true`. 
2. Turned on the gpaste extension.
3. Tried launching gnome-control-center

Resulting in:
```
Jul 23 11:27:04 nixos .gnome-control-[1908]: Settings schema 'org.gnome.GPaste' is not installed
```
