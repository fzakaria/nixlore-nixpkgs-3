From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support non-Linux kernels in NixOS
Date: Fri, 16 Apr 2021 18:44:36 +0000
Message-ID: <26850.c821454932@nixpkgs.nixlore.dev>
In-Reply-To: <26850@nixpkgs.nixlore.dev>
References: <26850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26850#issuecomment-821454932
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@netbsduser All those caveats sound find to me me. In fact, I would turn it around and say "initware focuses on the level of compat that is feasible and useful for an cross-distro journal" is useful for me. Basically, I hope we could end in a very synergistic situation where multi-kernel NixOS and initware are each greatly helped by the other.

--------

Also re sandboxing, I am personally interested in things like capsicum / CloudABI that I believe are conceptually simpler and nice interfaces as better candidates for cross-kernel support than the blunt jails/zones/namespaces we have today. I am hoping this could push that along, for example:
 - FreeBSD actually has merged capsicum / CloudABI unless I'm mistaken
 - I think systemd/initware principles are broadly compatable with that so a port is possible
 - I think the biggest problem with capsicum / CloudABI was the userland, which a 'initware + capsec" could help bootstrap
 - 🤞🤞🤞 If the above works out well, maybe it becomes worth someones while to dust of capsicum / CloudABI in linux.
 - 🤞🤞🤞 while I think upstream systemd doesn't care about supporting non-Linux, they may care about supporting capsicum in Linux.
 - I they do that, initware and systemd have a path to convergence after all.

This is all rather utopian, but i do believe it's faintly possible. I think capability-based security of this sort is the rare thing that:
 - is incremental, not reinventing the world all at once (especially if "cap land" can spawn conventional containers for "scoped" back compat)
 - Makes computing more secure
 - Makes programming easier

and that's rather compelling mix of great benefits + relatively low cost.

To be clear, I still think kernel diversity is compelling on it's own. A major victory on it's own, even. I bring up the above because I think kernel diversity for NixOS is also the best way to bring it about :).
