From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ceph error
Date: Fri, 13 Mar 2015 16:06:11 +0000
Message-ID: <6773.c79082647@nixpkgs.nixlore.dev>
In-Reply-To: <6773@nixpkgs.nixlore.dev>
References: <6773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6773#issuecomment-79082647
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, you probably dont want ceph to be mounted at boot. You probably want
neededForBoot = false or something. I do systemd mounts personally
On Mar 13, 2015 7:54 AM, "Arseniy Seroka" notifications@github.com wrote:

> lsmod | grep ceph gives me
> 
> ceph                  148666  0
> libceph               126803  1 ceph
> libcrc32c               1018  1 libceph
> fscache                35445  1 ceph
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/6773#issuecomment-79012256.
