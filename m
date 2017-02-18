From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos.cjdns: allow multiple cjdns networks and multiple UDP/ETH interfaces per network
Date: Sat, 18 Feb 2017 09:19:10 +0000
Message-ID: <22637.c280833416@nixpkgs.nixlore.dev>
In-Reply-To: <22637@nixpkgs.nixlore.dev>
References: <22637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22637#issuecomment-280833416
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wizeman I have been using your changes for a week and it works for me.
Thanks!

Here are more thoughts.

Most programs don't offer an option to choose, which network interface
to use (e.g. ping can select an interface, ssh cannot).  Those that
cannot, rely on kernel to choose the right one.  Kernel does it based on
the network, but this does not work for cjdns because all cjdns
addresses are always "on the same network" fc00::/8 from the kernels
point of view.  This means that configuring more than one cjdns network
attribute on a machine will make connections from this machine to any
cjdns network "unreliable", because the kernel will use "random" or "the
first activated" cjdns network, and if that is the wrong one, cjdns will
"hang", trying to find nonexisting route.

There are two use-cases:

1) So the case with multiple cjdns networks does not work for "leaf" or
   "outbound" nodes, or for nodes where somebody want to connect to the
   cjdns network and relying on the kernel choosing the right interface.

   So far people usually use cjdns to connect to the cjdns network from
   the local computer where the kernel routes does the first part of
   routing (towards the cjdns process).  This works when one cjdns
   network is configured only.

2) However, if it is used for the other use-cases mentioned (e.g. to
   gain cjdns IP addresses on the same machine), it works fine with
   multiple cjdns networks configured, because it is a cjdns router
   which routes the connections, not the local kernel.

I hope it makes sense, I am not sure how to describe the difference in
better words atm.  but if you try it, you'll understand.

So the question is, would it make sense to preserve backward
compatibility for the two different use-cases?  It seems that it
actually makes sense and would make everybody happy.

What do you think?
