From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: virtualbox 5.0 breaks /dev/vboxusb permissions
Date: Tue, 15 Sep 2015 15:24:27 +0000
Message-ID: <9736.c140428441@nixpkgs.nixlore.dev>
In-Reply-To: <9736@nixpkgs.nixlore.dev>
References: <9736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9736#issuecomment-140428441
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On NixOS 15.09.343.1b83abb (with VirtualBox 5.0.4) I get the same number of devices listed with/without sudo `[sudo] VBoxManage list usbhost`. My user is in the "vboxusers" group (of course).

```
$ ls -lR /dev/vbox*
crw-rw---- 1 root vboxusers 10, 58 Sep 15 17:11 /dev/vboxdrv
crw-rw-rw- 1 root root      10, 57 Sep 15 17:11 /dev/vboxdrvu
crw-rw---- 1 root vboxusers 10, 56 Sep 15 17:11 /dev/vboxnetctl

/dev/vboxusb:
total 0
drwxr-x--- 2 root vboxusers 100 Sep 15 17:11 001
drwxr-x--- 2 root vboxusers  60 Sep 15 17:11 002

/dev/vboxusb/001:
total 0
crw-rw---- 1 root vboxusers 189, 5 Sep 15 17:11 006
crw-rw---- 1 root vboxusers 189, 6 Sep 15 17:11 007
crw-rw---- 1 root vboxusers 189, 7 Sep 15 17:11 008

/dev/vboxusb/002:
total 0
crw-rw---- 1 root vboxusers 189, 129 Sep 15 17:11 002
```

@qknight: Still an issue? Are you on master or release branch now?
