From: "roedals" <roedals@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lib/utils: Add `fileSystems.<name>.depends` option and generalise fsBefore (fixes #86955)
Date: Tue, 05 May 2020 17:48:16 +0000
Message-ID: <86967.c624207721@nixpkgs.nixlore.dev>
In-Reply-To: <86967@nixpkgs.nixlore.dev>
References: <86967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86967#issuecomment-624207721
X-GitHub-Login: roedals
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, could we add a `fileSystem.<name>.depends` option that simply lists all mounts a mount depends on explicitly (in case there's more edge cases)? Something like
```nix
fsBefore = a: b: a.mountPoint == b.device
              || hasPrefix "${a.mountPoint}${optionalString (!(hasSuffix "/" a.mountPoint)) "/"}" b.device
              || hasPrefix "${a.mountPoint}${optionalString (!(hasSuffix "/" a.mountPoint)) "/"}" b.mountPoint
              || lib.elem a.mountPoint b.depends;
```
Edit: See [jakobrs:fsbefore-custom-depends](https://github.com/jakobrs/nixpkgs/tree/fsbefore-custom-depends) for an implementation of the `fileSystems.<name>.depends` option.
