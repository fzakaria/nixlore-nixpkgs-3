From: "spencerjanssen" <spencerjanssen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: conda-shell: ping: socket: Operation not permitted
Date: Wed, 17 Jul 2019 20:27:51 +0000
Message-ID: <54401.c512555563@nixpkgs.nixlore.dev>
In-Reply-To: <54401@nixpkgs.nixlore.dev>
References: <54401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54401#issuecomment-512555563
X-GitHub-Login: spencerjanssen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm trying to use `buildFHSUserEnv` to wrap a proprietary VPN and have similar issues when it tries to configure the network interface.  This happens even when entering the userenv as root.  I think the issue is the use of `CLONE_NEWUSER`.  `man 7 user_namespaces` says:

> The child process created by clone(2) with the CLONE_NEWUSER flag
starts out with a complete set of capabilities in the new user
namespace.  Likewise, a process that creates a new user namespace
using unshare(2) or joins an existing user namespace using setns(2)
gains a full set of capabilities in that namespace.  On the other
hand, that process has no capabilities in the parent (in the case of
clone(2)) or previous (in the case of unshare(2) and setns(2)) user
namespace, even if the new namespace is created or joined by the root
user (i.e., a process with user ID 0 in the root namespace).

If I understand correctly `ping` doesn't work because the new namespace doesn't have `CAP_NET_RAW` on the previous namespace's network interfaces.  I noticed that old versions of the chroot code avoided `CLONE_NEWUSER` for root but I'm not sure if or how this can be fixed for non-root users.
