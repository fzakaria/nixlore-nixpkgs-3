From: "antislava" <antislava@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make `fetch*` source derivation names (optionally) more descriptive and homogenize them across fetchers
Date: Mon, 10 Dec 2018 01:41:35 +0000
Message-ID: <49862.c445618138@nixpkgs.nixlore.dev>
In-Reply-To: <49862@nixpkgs.nixlore.dev>
References: <49862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49862#issuecomment-445618138
X-GitHub-Login: antislava
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@oxij
> For instance, repositories with `.gitattributes` file usually produce different hashes when switching between `fetchgit` and `fetchFromGitHub`. Some random examples: firefox/tor-browser/palemoon, qTox, linux, nixpkgs itself...

Thank you for the information - good to know about these cases.

BTW, I checked that both `builtins.fetchurl` (`<nix/fetchurl.nix>`) and `builtins.fetchTarball` accept the optional `name` argument (appended to the store path). Given that, I personally prefer the current solution https://github.com/NixOS/nixpkgs/pull/49862#issuecomment-436585365 (avoiding rebuilds on switching the `fetcher` by default but providing enough flexibility if needed) as it is.
