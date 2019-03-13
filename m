From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ZooKeeper clustering broken on 19.03 due to /etc/hosts change
Date: Wed, 13 Mar 2019 11:48:33 +0000
Message-ID: <57566.c472390128@nixpkgs.nixlore.dev>
In-Reply-To: <57566@nixpkgs.nixlore.dev>
References: <57566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57566#issuecomment-472390128
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For a system with a permanent IP address, that permanent IP address should be used here instead of 127.0.1.1.

I guess, the simplest solution is to add something like `networking.permanentIPv4` defaulting to `127.0.1.1` and use that in `/etc/hosts` generator.

A more complicated solution is to alias all IP addresses from all the statically configured interfaces to `networking.hostName` in `/etc/hosts` generator but I suspect that it would have unexpected side effects (and won't really help in your use case).
