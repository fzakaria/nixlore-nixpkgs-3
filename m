From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add `python3Packages.ckcc-protocol` package, and list it as a dependency for `electrum`.
Date: Sat, 14 Dec 2019 18:28:22 +0000
Message-ID: <66516.r332226283@nixpkgs.nixlore.dev>
In-Reply-To: <66516@nixpkgs.nixlore.dev>
References: <66516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66516#pullrequestreview-332226283
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

diff LGTM
commits LGTM
ckcc shows usage
electrum starts up just fine

only a very small difference in closure size:
```
$ nix path-info -Sh ./result
/nix/store/if5bzxc9ls6wmrql4fqkfsq3hbv0h1d8-electrum-3.3.8	 654.4M
[nix-shell:/home/jon/.cache/nix-review/pr-66516]$ nix path-info -Sh ./results/electrum
/nix/store/nmc3fraynkghqjm0cysgf38l9f50yz4m-electrum-3.3.8	 654.5M
```
```
[5 built, 29 copied (17.1 MiB), 10.0 MiB DL]
https://github.com/NixOS/nixpkgs/pull/66516
3 package were built:
electrum python37Packages.ckcc-protocol python38Packages.ckcc-protocol
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
