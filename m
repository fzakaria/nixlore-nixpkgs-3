From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tinc: remove unnecessary networking.interfaces
Date: Wed, 31 Oct 2018 15:01:48 +0000
Message-ID: <48682.c434721330@nixpkgs.nixlore.dev>
In-Reply-To: <48682@nixpkgs.nixlore.dev>
References: <48682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48682#issuecomment-434721330
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately this PR has broken some things for me:

since I used a configuration very similar to [the one on the wiki](https://nixos.wiki/wiki/Tinc#networking.interfaces) via `networking.interfaces`, I had to add the `virtual = true` and `virtualType = "tun"` to the interface, since they were removed in this PR.

I personally prefer the `network.interfaces` way, since it's clearer than coding and putting the scripts in `tinc-up` and `tinc-down`.

I was taken by surprise for the backport, and it could have gotten bad if my server were to be rebooted, since it auto-updates, and I wouldn't be able to access it via the Tinc VPN :-/

One way to make it backwards compatible would be to add an option `createInterface` that defaults to `true` and add the interface with the `virtual` and `virtualType` options in it.
