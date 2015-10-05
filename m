From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add allowedTCPPorts for opening firewall ports
Date: Mon, 05 Oct 2015 19:06:44 +0000
Message-ID: <10197.c145633918@nixpkgs.nixlore.dev>
In-Reply-To: <10197@nixpkgs.nixlore.dev>
References: <10197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10197#issuecomment-145633918
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there a reason we wouldn't want to keep all the logic for whats done to enable the module inside the modules configuration name space?

I see no inherent value in duplicating the functionality of `networking.firewall.allowedTCPPorts` in another namespace. What is the point? The example you cite, `services.minecraft-server.openFirewall`, doesn't do that. It provides some extra functionality -- i.e. it gives users a high-level option to decide whether or not to open the firewall without having them worry about port numbers, etc. It's not strictly necessary to provide that extra option, but there _is_ some added value in it. That added value seems to be missing from your proposal.
