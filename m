From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: aspellWithDicts fails when running aspell
Date: Wed, 16 Aug 2017 15:26:45 +0000
Message-ID: <28318.c322808616@nixpkgs.nixlore.dev>
In-Reply-To: <28318@nixpkgs.nixlore.dev>
References: <28318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28318#issuecomment-322808616
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've assigned myself but I won't have time to look into this until Tuesday.

What happens when you run
```
$ $(nix-build -E 'with import <nixpkgs> {}; aspellWithDicts(ps: with ps; [ en ])' )/bin/aspell
```
i.e., you run it directly from the store without `nix-shell` setting whatever env vars.
