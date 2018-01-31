From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: networking.interfaces.<name?>.virtualType: Documentation does not match implementation
Date: Wed, 31 Jan 2018 00:01:46 +0000
Message-ID: <34258.c361776835@nixpkgs.nixlore.dev>
In-Reply-To: <34258@nixpkgs.nixlore.dev>
References: <34258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34258#issuecomment-361776835
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did a bit of research: the code (added in 59f512ef7d21) is as old as the module itself and seems to be broken since [2015](https://botbot.me/freenode/nixos/2015-11-09/?msg=53724066&page=1) at least. I think this never worked as the check is present since [2009](https://github.com/shemminger/iproute2/commit/580fbd88f75cc9eea0d28a48c025b090eb9419a7), but I may be wrong.

Anyway I don't know what should be picked as default and based on what. What do you expect it to do?
Otherwise I would just remove the `null` option and make it mandatory.

cc @wkennington @davidak @fpletz
