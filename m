From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/network: remove 99-main.network
Date: Wed, 23 Oct 2019 12:13:47 +0000
Message-ID: <71790.c545414097@nixpkgs.nixlore.dev>
In-Reply-To: <71790@nixpkgs.nixlore.dev>
References: <71790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71790#issuecomment-545414097
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~This will  break: `networking.defaultGateway` , `network.defaultGateway6` ,`networking.search` and `networking.domain`.    I dont think it makes sense to have the default gateway shared for all interfaces, so I would prefer to just deprecate this option? I'm not sure when it would ever _not_ be buggy in the case of having more than one interface on a machine~~

Edit: nvm just read your comment we already have assertions for this
