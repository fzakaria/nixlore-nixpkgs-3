From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard: add module
Date: Tue, 23 Aug 2016 13:09:50 +0000
Message-ID: <17933.c241724632@nixpkgs.nixlore.dev>
In-Reply-To: <17933@nixpkgs.nixlore.dev>
References: <17933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17933#issuecomment-241724632
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added a commit to clean things up a little, not perfect but still an improvement.

> However, if the allowed IPs contain something laying outside of 192.168.2.0/24, such as 10.0.0.0/16, then you need to add those routes to the routing table: ip route add 10.0.0.0/16 dev wg0 in the unit.

Nix expression language is not really a general purpose language and doing a such thing programmatically could end in a little complicated an bloated code.
For the moment  I chose the easy alternative to add an `extraRoutes` option so the user can setup the extra routes they need.
