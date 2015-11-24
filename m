From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ibus: fix dconf dependency
Date: Tue, 24 Nov 2015 06:47:12 +0000
Message-ID: <11108.c159171457@nixpkgs.nixlore.dev>
In-Reply-To: <11108@nixpkgs.nixlore.dev>
References: <11108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11108#issuecomment-159171457
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is an common problem for most GNOME (gsettings) apps,
when the dconf GIO module is missing (eg: gedit), we get:

```
GLib-GIO-Message: Using the 'memory' GSettings backend.
Your settings will not be saved or shared with other applications.
```

Since there is no other gsettings backend, I think we should wrap all with dconf.

And, when the dconf service is not known by the user's dbus-daemon
(aka: dbus and dconf not installed in profile),
we'll get the ServiceUnkown error like this issue.

I think for non-GNOME (or non-NixOS), we have to propagated
(propagatedUserEnvPkgs?) `dconf` (or even `dbus`) to make those apps work.

@lethalman , what do you think?
