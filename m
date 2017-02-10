From: "carlsverre" <carlsverre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keybase: 1.0.18 -> 20170209.17b641d
Date: Fri, 10 Feb 2017 19:12:23 +0000
Message-ID: <22600.c279037812@nixpkgs.nixlore.dev>
In-Reply-To: <22600@nixpkgs.nixlore.dev>
References: <22600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22600#issuecomment-279037812
X-GitHub-Login: carlsverre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@puffnfresh looking forward to seeing the chroot'ed version.  Curious how KBFS is going to react to having the mount point outside of the chroot.  Will we need to mount it inside the chroot for things to work?

On the patchelf front - I think I have found the bug that causes it to fail to work for go compiled ELF's - and I have an *extremely* hacky solution that seems to work (I successfully used it to patch the deb binary version of the keybase binary to a nix packaged ld).  Going to keep pushing on that since it is widely applicable for us due to the prevalence of go binaries these days.  Don't block on me though since getting an updated keybase in nixpkgs should be top priority.
