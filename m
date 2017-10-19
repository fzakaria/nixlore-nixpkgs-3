From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rabbit MQ management UI is not accessing when running with nixos 17.09 + docker 17.09
Date: Thu, 19 Oct 2017 15:20:14 +0000
Message-ID: <30289.c337942015@nixpkgs.nixlore.dev>
In-Reply-To: <30289@nixpkgs.nixlore.dev>
References: <30289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30289#issuecomment-337942015
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess `virtualisation.docker.extraOptions = "--iptables=false";` does not work for Docker Swarm. (docker/swarm#1639)

It seems to be an `iptables` thing that does not work quite right, which I don't know much about.
Maybe @Mic92 can help, you seem to be knowledgeable when it comes to iptables :)
Do you think this is the issue mentioned in #24326 ?
How would we deal with it?
