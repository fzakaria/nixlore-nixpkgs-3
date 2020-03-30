From: "c7h" <c7h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wireguard Interface Setup should be more resilient & user friendly
Date: Mon, 30 Mar 2020 14:09:26 +0000
Message-ID: <41874.c606022360@nixpkgs.nixlore.dev>
In-Reply-To: <41874@nixpkgs.nixlore.dev>
References: <41874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41874#issuecomment-606022360
X-GitHub-Login: c7h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It doesn't seem happy when `wg0` already exists...
> 
> I have done two things, both of which were necessary, to resolve this:
> 
>     1. Delete the `wg0` link manually (`sudo ip link wg0 delete`)
> 
>     2. Make sure the path to the private key exists (if not, you get a different failure in the journal, with `fopen` failing).

The command is `sudo ip link delete dev wg0`. You can build it in your conf as pre-setup command, but it has the nasty side effect that it possible interferes with other connections.
