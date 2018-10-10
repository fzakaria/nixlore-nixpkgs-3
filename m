From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Increase Virtualbox disk image size
Date: Wed, 10 Oct 2018 18:41:54 +0000
Message-ID: <46649.c428685712@nixpkgs.nixlore.dev>
In-Reply-To: <46649@nixpkgs.nixlore.dev>
References: <46649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46649#issuecomment-428685712
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder if there might be a way to ship a VBox OVA with a native VDI disk... At least it would be easier to extend it afterwards.

@obadz I think I understand the motivation behind commit 80660f8 but what do you think would be the consequences _now_ of converting the raw disk to VDI **given that** the raw disk is later deleted?

Or to put it in code :
```fish
echo "creating VirtualBox pass-through disk wrapper (no copying invovled)..."
VBoxManage convertfromraw $diskImage disk.vdi --format VDI
[...]
rm -v $diskImage
```

Using the [native commands](https://www.virtualbox.org/manual/ch08.html#idm5701) of VBox.
