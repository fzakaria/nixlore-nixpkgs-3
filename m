From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virt-manager: update to 1.0.1, fix&update dependencies, gtk3 support
Date: Sun, 23 Mar 2014 21:59:11 +0000
Message-ID: <2015.c38398912@nixpkgs.nixlore.dev>
In-Reply-To: <2015@nixpkgs.nixlore.dev>
References: <2015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2015#issuecomment-38398912
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@offlinehacker: Awesome!

I did another attempt at this just a few days ago (https://github.com/bjornfor/nixpkgs/tree/virt-manager-version-bump2), but I still had this runtime issue:

`RepositoryError: Requiring namespace 'Gtk' version '2.0', but '3.0' is already loaded`

But your version doesn't suffer from that :-)

How did you test it? I tried to create a new Ubuntu VM at when starting the install I get

```
Unable to complete install: 'unsupported configuration: USB redirection is not supported by this version of QEMU'
```

and cannot seem to turn off this "feature" from the VM (at least on the first attempt). I guess wee need to compile QEMU with spice + USB redirect support? 

Where do you see complaining about avahi? Is that the startup screen message "Could not detect a default hypervisor"? That is slightly annoying compared to the 0.9.x version where it'd autoconnect to local libvirtd. Googling for that error indicates that it's at least not specific to nixos.

Since I couldn't create a VM with 1.x, I went back to 0.9.x and created one. Then I switched to virt-manager 1.x and tried to open the console of that machine:

```
Error connecting to graphical console:
Could not locate vnc_display_new: (null)
```

Any ideas?
