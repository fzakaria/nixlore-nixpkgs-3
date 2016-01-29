From: "pstn" <pstn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam Controller unable to pair
Date: Fri, 29 Jan 2016 15:21:24 +0000
Message-ID: <10646.c176807019@nixpkgs.nixlore.dev>
In-Reply-To: <10646@nixpkgs.nixlore.dev>
References: <10646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10646#issuecomment-176807019
X-GitHub-Login: pstn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm that behaviour. The device node does not become world writeable when I connect the device but as soon as I execute `sudo udevadm trigger` but the group always gets set correctly.

We need to set the file to world writeable because there are only a limited number of groups in the chroot. Most of the time this means that the device node is owned by nobody:nogroup there. After discovering that my primary group is in the chroot I set that group up as the owner of the device node and the controller startet to work as expected.

I guess the probable fix here is to transfer all the groups to the chroot, or create a configuration option `foo.steamcontroller.enabled` that adds the udev rules with a custom group of our chosing e.g. `steamcontroller` that also exists in the chroot and `foo.steamcontroller.users` that adds all the users defined in a list to this group.
