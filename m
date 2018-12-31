From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Remove huge packages
Date: Mon, 31 Dec 2018 09:13:52 +0000
Message-ID: <53092.c450623323@nixpkgs.nixlore.dev>
In-Reply-To: <53092@nixpkgs.nixlore.dev>
References: <53092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53092#issuecomment-450623323
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree with @Ma27 on this, having a Nix setup makes it a lot more comfortable to set up and maintain stuff like this.

As most of codimd's size comes from the generated node dependencies, maybe another approach would be more sensible. Instead of just removing the whole thing, has there ever been any attempt to move out the generated node-packages and then reference them via fetchurl or something similar? I know that this is not the optimal solution but it would certainly reduce the size of nixpkgs :)
