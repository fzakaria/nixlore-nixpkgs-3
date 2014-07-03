From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installing ZFS on the initial boot
Date: Thu, 03 Jul 2014 00:13:35 +0000
Message-ID: <3125.c47853103@nixpkgs.nixlore.dev>
In-Reply-To: <3125@nixpkgs.nixlore.dev>
References: <3125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3125#issuecomment-47853103
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I'm guessing the "pool/root" filesystem is supposed to be the root filesystem in your system, right? 

The conflict is that the "pool" filesystem is also configured to be mounted as the root filesystem, as its "mountpoint" property is set to "/". This is what the zfs-mount service tries to mount. 

Assuming you don't want to store data in the "pool" filesystem, can you run the command "zfs set mountpoint=none pool" and see if it solves your problem?
