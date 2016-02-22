From: "kampfschlaefer" <kampfschlaefer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [WIP, RFC] networking: add veth pairs via nix config
Date: Mon, 22 Feb 2016 20:06:03 +0000
Message-ID: <13181.c187362171@nixpkgs.nixlore.dev>
In-Reply-To: <13181@nixpkgs.nixlore.dev>
References: <13181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13181#issuecomment-187362171
X-GitHub-Login: kampfschlaefer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Did you have a use case in mind here? I mean, as you point out, this can't be used with typical container tools, because one half of the veth pair will be destroyed when the target namespace is destroyed. Also, such tools probably expect to create/configure the veth pairs themselves anyway.

The use-case in my mind is containers with more then one virtual interface and all these interfaces placed into bridges on the outside of the container. For example a bridge lan and a bridge dbnet and the containers have their first veth pair in the lan bridge and the second in the dbnet bridge. And the lan-bridge might also have the physical interface of the host.

I am currently evaluating several ways to accomplish that. I see that systemd-nspawn also supports using more the one veth-pair but for all but the first you would need additional code to handle these special things like bridging.
And somehow it feels cleaner for me to define these connections as network interfaces similar to the other network stuff then to define these things as options for nixos-containers.
