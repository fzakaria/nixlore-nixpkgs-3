From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: riot-web conf override broken
Date: Sun, 01 Mar 2020 11:56:45 +0000
Message-ID: <81416.c593088668@nixpkgs.nixlore.dev>
In-Reply-To: <81416@nixpkgs.nixlore.dev>
References: <81416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81416#issuecomment-593088668
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think the change intentionally broke compatibility; maybe this should not have been backported to stable. In any case you should rewrite the `conf` option in Nix or if you can't call `builtins.fromJSON` on it.

Ohh, that's right. I wish I looked at things a bit closer before backporting that to 19.093
That's a non backwards compatible change. Plus, people that switch to a version with this will have no warning or ways to figure it out.
