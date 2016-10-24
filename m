From: "timbertson" <timbertson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't buld ruby on darwin: cannot coerce a set to a string
Date: Mon, 24 Oct 2016 02:21:02 +0000
Message-ID: <19817.c255634237@nixpkgs.nixlore.dev>
In-Reply-To: <19817@nixpkgs.nixlore.dev>
References: <19817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19817#issuecomment-255634237
X-GitHub-Login: timbertson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like this was indeed due to an old version of nix. I managed to rollback channels and then update nix to 0.11 with:
```
nix-env -p /nix/var/nix/profiles/per-user/<...>/channels --list-generations
nix-env -p /nix/var/nix/profiles/per-user/<...>/channels -G 10
nix-env --upgrade '*'
```
