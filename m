From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ACME renewals fail due to DNS being unavailable during switch
Date: Tue, 20 Oct 2020 19:22:47 +0000
Message-ID: <85794.c713085557@nixpkgs.nixlore.dev>
In-Reply-To: <85794@nixpkgs.nixlore.dev>
References: <85794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85794#issuecomment-713085557
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be fixed on 20.09.

On 20.03, when using [`simple-nixos-mailserver`](https://nixos-mailserver.readthedocs.io) (which installs `kresd`, the `knot-resolver`), I got the 

> ```
> Get "https://acme-v02.api.letsencrypt.org/directory": dial tcp: lookup acme-v02.api.letsencrypt.org: device or resource busy
> ```

and I couldn't `curl https://acme-v02.api.letsencrypt.org/directory` either there.

I found that according to https://logs.nix.samueldr.com/nixos/2020-02-23#3099629; @Infinisil had a very similar problem with a server that ran its own DNS server.

For me the upgrade to 20.09 on the same machine fixes it.

But I'm not sure which concrete nixpkgs change fixed it.
