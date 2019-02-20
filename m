From: "artemist" <artemist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: 5.2.28 -> 6.0.6
Date: Wed, 20 Feb 2019 16:24:32 +0000
Message-ID: <53120.c465650110@nixpkgs.nixlore.dev>
In-Reply-To: <53120@nixpkgs.nixlore.dev>
References: <53120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53120#issuecomment-465650110
X-GitHub-Login: artemist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also had a problem when recovering saves (it talked about pgm). It may have been a change in the state save format, since when I discarded and restarted the machine everything was working, including NVMe and USB 2.0. The extpack is also listed as functioning and installed.

```
$ VBoxManage list extpacks
Extension Packs: 1
Pack no. 0:   Oracle VM VirtualBox Extension Pack
Version:      6.0.4
Revision:     128413
Edition:      
Description:  USB 2.0 and USB 3.0 Host Controller, Host Webcam, VirtualBox RDP, PXE ROM, Disk Encryption, NVMe.
VRDE Module:  VBoxVRDP
Usable:       true 
Why unusable: 
```

If we have different problems, what do you get when you list extension packs?

Additionally, question about the tests: Have they ever been able to run on non-AMD cpu's? VirtualBox 6.0 says that it supports nested AMD-v but not VT-x
