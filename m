From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lsb_release useless on NixOS
Date: Tue, 21 Feb 2017 12:58:30 +0000
Message-ID: <22729.c281337519@nixpkgs.nixlore.dev>
In-Reply-To: <22729@nixpkgs.nixlore.dev>
References: <22729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22729#issuecomment-281337519
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Ubuntu the path is `/etc/lsb-release` and it has a different content than `/etc/os-release`.

### /etc/lsb-release

```
DISTRIB_ID=Ubuntu
DISTRIB_RELEASE=16.04
DISTRIB_CODENAME=xenial
DISTRIB_DESCRIPTION="Ubuntu 16.04.2 LTS"
```

### /etc/os-release

```
NAME="Ubuntu"
VERSION="16.04.2 LTS (Xenial Xerus)"
ID=ubuntu
ID_LIKE=debian
PRETTY_NAME="Ubuntu 16.04.2 LTS"
VERSION_ID="16.04"
HOME_URL="http://www.ubuntu.com/"
SUPPORT_URL="http://help.ubuntu.com/"
BUG_REPORT_URL="http://bugs.launchpad.net/ubuntu/"
VERSION_CODENAME=xenial
UBUNTU_CODENAME=xenial
```

I installed the lsb-release package on NixOS 16.09 and created `/etc/lsb-release`, but still get:

```
LSB Version:	n/a

```

I also renamed `/etc/lsb-release` to `/etc/lsb_release` but still same output.

Should we also include this package by default that people can use it to see on what type of system they are?
