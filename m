From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pinning nixpkgs in configuration.nix?
Date: Sun, 09 Jun 2019 07:21:40 +0000
Message-ID: <62832.c500191422@nixpkgs.nixlore.dev>
In-Reply-To: <62832@nixpkgs.nixlore.dev>
References: <62832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62832#issuecomment-500191422
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suppose that'll work, thanks! But I would still love to see some better built-in support for pinning the nixpkgs commit..

In that example:
- do I need to specify `-I nixos-config=...`?
- do I need to specify `nix.nixPath` in `configuration.nix`?
- is that `-I nixpkgs=...` in `nixos-rebuild` sufficient for setting the nixpkgs for all subsequent calls to `nix-shell`, `nixos-rebuild` etc or do I need to set `nix.nixPath` or something else for that?

How about this: Could I pin nixpkgs with `nix-channel` somehow? Some very sloppy pseudo sketching:

```
nix-channel --add mynixpkgs.nix nixos
```

And mynixpkgs.nix would be something like:

```
builtins.fetchTarball {....}
```

Then, changing nixpkgs commit would require modiyfying mynixpkgs.nix, calling nix-channel and then I can run any nixos-rebuild or nix-shell or anything consistently. Does this make sense?
