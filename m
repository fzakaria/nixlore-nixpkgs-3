From: "qknight" <qknight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VirtualBox and VLC segfaults related to QT_PLUGIN_PATH
Date: Wed, 28 Oct 2015 18:43:38 +0000
Message-ID: <9732.c151947991@nixpkgs.nixlore.dev>
In-Reply-To: <9732@nixpkgs.nixlore.dev>
References: <9732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9732#issuecomment-151947991
X-GitHub-Login: qknight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One way to get it working for me is running:

```
nix-shell --pure -p linuxPackages.virtualbox --command VirtualBox
```

Once a virtual machine is running, indicated by having the VirtualBox application running as well as another X-Window with the title of the selected virtual machine i never run into the error condition described by the OP afterwards. Interestingly, this holds true even if i close all VirtualBox related applications as well as the pure nix-shell and start it from a normal shell where it originally would bring up something like: Virtualbox[number]: segfault at ...
