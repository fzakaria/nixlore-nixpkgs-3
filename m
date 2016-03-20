From: "aragnon" <aragnon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS: systemd couldn't unmount NFS mount
Date: Sun, 20 Mar 2016 21:26:07 +0000
Message-ID: <2377.c199028971@nixpkgs.nixlore.dev>
In-Reply-To: <2377@nixpkgs.nixlore.dev>
References: <2377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2377#issuecomment-199028971
X-GitHub-Login: aragnon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found a problem related to this; NixOS is not pure w.r.t. the current working directory. That is, the directory in which the nixos-rebuild command is being executed in, has an influence on the semantics of nixos-rebuild, which IMHO, should not happen. (For example when umounting that directory.) 

In the scripts I write myself, I usually change directory to /tmp before doing anything; I'd expect nixos-rebuild to also do that internally.
