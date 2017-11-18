From: "chris-martin" <chris-martin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs manual: how to make a patch file with git
Date: Sat, 18 Nov 2017 01:10:16 +0000
Message-ID: <31778.c345405908@nixpkgs.nixlore.dev>
In-Reply-To: <31778@nixpkgs.nixlore.dev>
References: <31778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31778#issuecomment-345405908
X-GitHub-Login: chris-martin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd be happy to change

```bash
git diff > nixpkgs/pkgs/the/package/0001-changes.patch
```

to

```bash
nix-shell --pure --packages git patchutils --run "git diff | filterdiff --strip=0 --clean > nixpkgs/pkgs/the/package/0001-changes.patch"
```

Not including extraneous information in the nixpkgs repo seems very desirable to me. The command is harder to understand, but in exchange you get a patch file that's easier to understand, so seems like a worthwhile tradeoff.
