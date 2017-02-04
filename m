From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glusterfs: add service
Date: Sat, 04 Feb 2017 09:30:42 +0000
Message-ID: <22225.c277431490@nixpkgs.nixlore.dev>
In-Reply-To: <22225@nixpkgs.nixlore.dev>
References: <22225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22225#issuecomment-277431490
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did some digging and I couldn't get gluster running as non root. The main reason as stated [here](http://lists.gluster.org/pipermail/gluster-users/2009-September/003075.html) is that gluster uses the underlying filesystem to store ACL etc. So it needs to be able to create and delete files as any user.

Further it is also required to disable the firewall or at least open a port range as gluster doesn't only use some fixed ports.
