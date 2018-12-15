From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test/ipv6: Specify port in curl
Date: Sat, 15 Dec 2018 06:51:22 +0000
Message-ID: <51274.c447543039@nixpkgs.nixlore.dev>
In-Reply-To: <51274@nixpkgs.nixlore.dev>
References: <51274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51274#issuecomment-447543039
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another way would be to add an assertion like:

```nix
assert !lib.any (lib.hasSuffix "fix-ipv6-url-parsing.patch") curl.patches; ...
```

... however that might be racy if a new upstream version of `curl` is released before the next staging merge.
