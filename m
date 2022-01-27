From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enable debug symbols for all packages
Date: Thu, 27 Jan 2022 22:09:09 +0000
Message-ID: <18530.c1023682853@nixpkgs.nixlore.dev>
In-Reply-To: <18530@nixpkgs.nixlore.dev>
References: <18530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18530#issuecomment-1023682853
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's a very good point. I think (hope) that it would be rare enough for debug symbols to be incompatible with the binaries that this isn't a major issue, but if it ever does happen we need a way to get a derivation rebuilt with the outputs replacing the previous versions... and I'm not sure what the best ergonomics for that would be. I have three ideas currently:

- Alter `nix-store --repair-path` so that it will rebuild the path even if it's not corrupted; this would allow solving the problem with `nix-store --repair-path $path --substituters ''`. This is the closest we already have to this functionality, AFAIK;
- A new flag for `nix-build` and `nix-store -r` which would behave sort of like `--check` (in that it rebuilds the path even if it's already there or if it can be substituted) and sort of like `--repair-path` (replacing what's currently in the store);
- A new command, `nix rebuild`.

I'm not very happy with any of these, if anyone has any good ideas I'd appreciate them!
