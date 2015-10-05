From: "polynomial" <polynomial@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add allowedTCPPorts for opening firewall ports
Date: Mon, 05 Oct 2015 16:52:25 +0000
Message-ID: <10197.c145596823@nixpkgs.nixlore.dev>
In-Reply-To: <10197@nixpkgs.nixlore.dev>
References: <10197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10197#issuecomment-145596823
X-GitHub-Login: polynomial
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using this in nixops, the problem we run into is that if we have a node definition that pulls into two services and they both set firewall ports using 'networking.firewall.*' then when you merge them together you only get one set of ports (both services don't have their ports open). Here is a gist which I hope helps explain the problem: https://gist.github.com/polynomial/7f3ea09e27b422e9aea8
The merge at the 'module' level works so if you have services that do it like the minecraft-server and just 'enable' the firewall then all ports done that way are successfully added. I'll hop on IRC too.
