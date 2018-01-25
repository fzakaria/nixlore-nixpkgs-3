From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: question: Nix expression to obtain configured IPv4 DHCP address
Date: Thu, 25 Jan 2018 21:29:29 +0000
Message-ID: <34266.c360606556@nixpkgs.nixlore.dev>
In-Reply-To: <34266@nixpkgs.nixlore.dev>
References: <34266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34266#issuecomment-360606556
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The NixOS configuration is first evaluated and then a system is generated based on it. The address of a DHCP interface is not defined at this point and can change at any later time, how would Nix now that before the system is even running?

Depending of what you are trying to do, yes, calling `ip addr` might work. You mean it's not "functional" in the sense of being a side effect/not deterministic? You will be simply declaring a shell command that will be executed at "runtime", much like the `main` of a Haskell program: the Nix configuration is still deterministic.
