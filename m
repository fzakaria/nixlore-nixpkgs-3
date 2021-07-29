From: "notfed" <notfed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome: can't edit user profile
Date: Thu, 29 Jul 2021 17:56:16 +0000
Message-ID: <10025.c889345575@nixpkgs.nixlore.dev>
In-Reply-To: <10025@nixpkgs.nixlore.dev>
References: <10025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10025#issuecomment-889345575
X-GitHub-Login: notfed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I can set profile picture using the Control Center just fine on NixOS with GNOME 3.24, modulo #29983.
> 
> This doesn't seem to be the case on GNOME 40.1 for me (in the Wayland variant at least, I haven't tried the XOrg one).

I second this. Can't set a profile picture using Control Center.  It allows me to choose an image, even crop it, but when I click "Select", the crop screen just closes and the selected icon has not changed. Similar to this post: [1].

I can however do `cp icon.png /var/lib/AccountsService/icons/$USER` which works fine.

In case it's something about the image itself that's causing the problem, I'm using this: 

![rick](https://user-images.githubusercontent.com/28705/127541856-53b275c3-8d12-4d60-bc45-9b6453e991ee.png)

```
$ nixos-version
21.05.1590.63ee5cd99a2 (Okapi)
$ gnome-shell --version
GNOME Shell 40.1
```

[1] https://askubuntu.com/questions/1045678/cannot-select-file-for-user-profile-image-in-18-04
