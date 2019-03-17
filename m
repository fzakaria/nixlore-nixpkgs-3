From: "bebehei" <bebehei@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: docker with thinlvm: pvcreate not in $PATH
Date: Sun, 17 Mar 2019 15:09:39 +0000
Message-ID: <57797.c473674596@nixpkgs.nixlore.dev>
In-Reply-To: <57797@nixpkgs.nixlore.dev>
References: <57797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57797#issuecomment-473674596
X-GitHub-Login: bebehei
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, to bother you guys with this.

I'm a newbie and before filing this issue, I only looked into the package, but not into the docker module. :man_facepalming: 

Enhancing the path in the module, was an easy fix and rebuilding my OS from the local git repo yielded quick results:

```
$> journalctl --unit docker
Mar 17 15:50:43 falafel dockerd[10758]: time="2019-03-17T15:50:43.240058227+01:00" level=warning msg="[graphdriver] WARNING: the devicemapper storage-driver is deprecated, and will be removed in a future release"
[...]
Mar 17 15:50:44 falafel dockerd[10758]: Error starting daemon: error initializing graphdriver: /dev/mapper/luks-docker>
```

So, the docker devicemapper is deprecated. And additionally, when restarting, dockerd fails with the error message in the second line.

So, it looks like, dockerd doesn't even recognise its own LVM devices?! Idk what the real issue is here, but I guess it's an upstream issue and while it's deprecated, I guess it won't get fixed.

So, I'll fallback to a big ext4 FS on this drive, mounted on `/var/lib/docker`. :see_no_evil:

Sorry to bother you guys. You do an awesome job. And special thanks to the inventor of "build your OS out of a git repo"!  :100:
