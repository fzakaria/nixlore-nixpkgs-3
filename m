From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nixos-rebuild switch` spends too much time checking ACME certs
Date: Tue, 18 Jun 2019 16:26:33 +0000
Message-ID: <62958.c503210835@nixpkgs.nixlore.dev>
In-Reply-To: <62958@nixpkgs.nixlore.dev>
References: <62958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62958#issuecomment-503210835
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> apparently one by one, without any parallelization, if the timing is any indication.

I'm almost certain this is not the case. the cert services dont depend on eachother, so they should start up in parallel. You could verify this with the output of `systemd-analyze graph`. Unless `simp_le` does its own locking and retrying when multiple instances of it are running.

Anyhow, I've been rewriting the acme module because it has a few bugs I ran into. Perhaps I can tackle this one too. Do you have any suggestions on how we should tackle this? I'll open a PR for that soonish. it's still all local. One of the things it does is actually remove `acme-certificates.target` and make `nginx/lighttpd` directly depend on the corresponding services to fix https://github.com/NixOS/nixpkgs/issues/60180 
However, I don't think that will solve slow startup times.

The reason why they get started up on every switch is because `nginx.service` has a `Wants=acme-certificates.target`.  (https://github.com/arianvp/nixpkgs/blob/master/nixos/modules/security/acme.nix#L359). (Or in my case a list of `acme-${cert}.service`) I wonder if we can drop that. however I think that will break the first time bootstrap of certs, so we'll have to find a way to get them started the first time you deploy the certificates.
