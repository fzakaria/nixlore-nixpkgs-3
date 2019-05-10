From: "Shados" <Shados@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS services: When to have a package option
Date: Fri, 10 May 2019 05:36:52 +0000
Message-ID: <50476.c491162616@nixpkgs.nixlore.dev>
In-Reply-To: <50476@nixpkgs.nixlore.dev>
References: <50476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50476#issuecomment-491162616
X-GitHub-Login: Shados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ekleog 
> 
>     * Before, `9.47s user 0.68s system 133% cpu 7.599 total`
> 
>     * After, `9.11s user 0.56s system 135% cpu 7.118 total`

This is interesting, but for the results to be useful you'd really need to take some steps to exclude other factors from influencing the benchmark (e.g. by running each case many times over and looking at the distribution of results). 0.48s is a lot more of a change than I would expect for only 19 less options; it seems likely the difference has more to do with other things happening on the system during the tests.

-------

Some thoughts:
- A `package` option is the only visible thing blocking #48036 and #48289 from being merged, which is odd given this issue doesn't appear to have reached any kind of consensus.
- While it is true you can use overlays to override service packages, this becomes more problematic if you are sharing a nixpkgs build between several machines (e.g. because you're using nixops or morph) and only want to override the package on one of them ([example issue using morph](https://github.com/DBCDK/morph/issues/34)). This is an issue that could be fixed with nixpkgs changes, but is not at this point.
- The stated concerns are evaluation time, and "option bloat in general". Is impact on evaluation time significant? Is "option bloat" an issue for non-performance reasons? Will the answers to those questions still be true if/when either nix-flakes, or configurations as a language feature, are implemented?
