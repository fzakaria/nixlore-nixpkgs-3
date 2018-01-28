From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: aspell cannot find installed dictionaries when using nix-shell
Date: Sun, 28 Jan 2018 13:13:48 +0000
Message-ID: <34308.c361062142@nixpkgs.nixlore.dev>
In-Reply-To: <34308@nixpkgs.nixlore.dev>
References: <34308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34308#issuecomment-361062142
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By default `aspell` searches only in `NIX_PROFILES`, and not in derivations that are added in`nix-shell`. The following is supported though:
```
nix-shell -p 'aspellWithDicts(ps: [ ps.en ])'
```
