From: "charles-dyfis-net" <charles-dyfis-net@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Does beesd actually work?
Date: Wed, 27 May 2020 16:11:44 +0000
Message-ID: <88955.c634772869@nixpkgs.nixlore.dev>
In-Reply-To: <88955@nixpkgs.nixlore.dev>
References: <88955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88955#issuecomment-634772869
X-GitHub-Login: charles-dyfis-net
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > if you're running a bunch of lxc containers, you'd want to directly mount a shared Nix store into all of their namespaces, so that shared store wouldn't be duplicated (and require deduplication) in the first place.
> 
> can you give me a hint how to do that in practice?

Something like:

```
lxc.mount.entry = /nix/store nix/store none defaults,bind.ro 0.0
```
