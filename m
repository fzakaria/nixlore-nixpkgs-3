From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virt-manager: update to 1.0.1, fix&update dependencies, gtk3 support
Date: Tue, 01 Apr 2014 19:09:54 +0000
Message-ID: <2015.c39245807@nixpkgs.nixlore.dev>
In-Reply-To: <2015@nixpkgs.nixlore.dev>
References: <2015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2015#issuecomment-39245807
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@offlinehacker: Thanks for the update!

I rebuilt my system with this PR on top of the current channel. Opening earlier created VMs (QEMU/KVM) result in the same VNC error:

```
Error connecting to graphical console:
Could not locate vnc_display_new: (null)
```

Creating a new QEMU VM seems to work now; there is no "USB redirection" error. But when trying to view its console I get

```
Error connecting to graphical console:
could not get a reference to type class
```

So it seems there are still two issues left to resolve :-/
