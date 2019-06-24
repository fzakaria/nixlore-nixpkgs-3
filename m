From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-optimise doesn't run in a container of *any* host
Date: Mon, 24 Jun 2019 18:37:48 +0000
Message-ID: <63578.c505129160@nixpkgs.nixlore.dev>
In-Reply-To: <63578@nixpkgs.nixlore.dev>
References: <63578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63578#issuecomment-505129160
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wow, that claim surprises me a lot! Maybe the whole point of containers *as a devops deployment vehicle* is that they don't change, but containers have other uses than that! I would say that their ‘whole idea’ is allowing software to run within a custom Linux environment that is isolated from the host, without the overhead of full machine virtualization. That environment doesn't have to be immutable.

I keep a long-running NixOS container on my dev machine, as a platform for running NixOps deployments and developing and testing Nix configurations to be pushed to servers. What would I get out of recreating that container every time I want to update its Nix store? As a container, there's so little overhead to keeping it running and managing itself; I just put my NixOps management timers in the container, enable `system.autoUpgrade`, and leave it up all the time. So yeah, it's a container that changes at run time, just like my dev machine changes at run time, just like *most computers* (that aren't ephemeral, single-app VMs) change at run time. What's so terrible about that, as long as everything in the container is still reproducible and transactional?
