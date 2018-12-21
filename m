From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Segmentation fault when launching gnome-boxes
Date: Fri, 21 Dec 2018 13:00:20 +0000
Message-ID: <52611.c449382441@nixpkgs.nixlore.dev>
In-Reply-To: <52611@nixpkgs.nixlore.dev>
References: <52611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52611#issuecomment-449382441
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm unable to reproduce this on b0ccd8be8e4. Ran a nix-diff and got these changes:
```
    - freerdp-2.0.0-rc3
    - libvirt-4.7.0
    - qemu-3.0.0
    - webkitgtk-2.22.4
    + freerdp-2.0.0-rc4
    + libvirt-4.10.0
    + qemu-3.1.0
    + webkitgtk-2.22.5
```
So one of these probably fixed the issue.
