From: "Phreedom" <Phreedom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS Azure image
Date: Mon, 16 Feb 2015 15:06:44 +0000
Message-ID: <3986.c74521531@nixpkgs.nixlore.dev>
In-Reply-To: <3986@nixpkgs.nixlore.dev>
References: <3986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3986#issuecomment-74521531
X-GitHub-Login: Phreedom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current status is: if you provide the right custom data, the image boots, 
obtains IPs and otherwise works.

Agent is still a todo item and without it, the vm is going to be permanently 
"provisioning" and will fail load balancer health checks.

Unfortunately, the agent is a mess. It insists on rewriting files, making 
substantial config changes. It isn't that hard to stub/comment out the unwanted 
things, but it's a very flaky solution because there are many of them and an 
agent update can arrive at any time. Reimplementing the relevant functionality 
also doesn't look very feasible either :(

Luckily, we still have basic functionality working without it, so at least the 
chance of bricking hundreds of vms is low.
