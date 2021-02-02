From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nondeterministic behaviour of nixos containers
Date: Tue, 02 Feb 2021 21:14:57 +0000
Message-ID: <54389.c771992423@nixpkgs.nixlore.dev>
In-Reply-To: <54389@nixpkgs.nixlore.dev>
References: <54389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54389#issuecomment-771992423
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We currently start systemd-nspawn directly for declarative containers. Systemd-nspawn talks with the kernel directly to issue iptables rules. I think there is a race condition when multiple systemd-nspawn container are run in parallel. One solution might be to use systemd-machined or create all containers in serial instead parallel.
