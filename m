From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check-meta: don't execute check-meta.nix 15,000 times
Date: Thu, 11 Apr 2019 19:00:30 +0000
Message-ID: <59323.c482253971@nixpkgs.nixlore.dev>
In-Reply-To: <59323@nixpkgs.nixlore.dev>
References: <59323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59323#issuecomment-482253971
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


If I compare the stats of ofborg's meta check run via:

    curl -o outpaths.nix https://raw.githubusercontent.com/NixOS/ofborg/released/ofborg/src/outpaths.nix
    NIX_SHOW_STATS=1 GC_INITIAL_HEAP_SIZE=4g nix-env -f ./outpaths.nix -qaP --no-name --out-path --arg checkMeta true > out-paths 2> before.stats.check-meta

(and run again after this commit, to (after.stats.check-meta`)

I get a stats change of:

| stat                       | before         | after          | Δ               | Δ%      |
|:---------------------------|---------------:|---------------:|:----------------|--------:|
| **cpuTime**                |        134.213 |        137.059 | 🡕 2.846         |   2.12% |
| **envs-bytes**             |  3,900,878,824 |  3,599,483,208 | 🡖 301,395,616   |  -7.73% |
| **envs-elements**          |    214,426,071 |    185,881,709 | 🡖 28,544,362    | -13.31% |
| **envs-number**            |    136,591,891 |    132,026,846 | 🡖 4,565,045     |  -3.34% |
| **gc-heapSize**            | 11,400,048,640 | 12,314,890,240 | 🡕 914,841,600   |   8.02% |
| **gc-totalBytes**          | 25,976,895,104 | 24,510,730,432 | 🡖 1,466,164,672 |  -5.64% |
| **list-bytes**             |  1,665,290,080 |  1,665,290,080 | 0               |         |
| **list-concats**           |      7,264,417 |      7,264,417 | 0               |         |
| **list-elements**          |    208,161,260 |    208,161,260 | 0               |         |
| **nrAvoided**              |    191,359,384 |    179,693,660 | 🡖 11,665,724    |  -6.10% |
| **nrFunctionCalls**        |    119,665,062 |    116,348,547 | 🡖 3,316,515     |  -2.77% |
| **nrLookups**              |     80,996,257 |     76,069,825 | 🡖 4,926,432     |  -6.08% |
| **nrOpUpdateValuesCopied** |    213,930,649 |    213,930,649 | 0               |         |
| **nrOpUpdates**            |     12,025,937 |     12,025,937 | 0               |         |
| **nrPrimOpCalls**          |     88,105,604 |     86,451,598 | 🡖 1,654,006     |  -1.88% |
| **nrThunks**               |    196,842,046 |    175,126,702 | 🡖 21,715,344    | -11.03% |
| **sets-bytes**             |  7,678,424,816 |  7,285,766,968 | 🡖 392,657,848   |  -5.11% |
| **sets-elements**          |    310,241,300 |    294,373,187 | 🡖 15,868,113    |  -5.11% |
| **sets-number**            |     29,079,202 |     27,601,310 | 🡖 1,477,892     |  -5.08% |
| **sizes-Attr**             |             24 |             24 | 0               |         |
| **sizes-Bindings**         |              8 |              8 | 0               |         |
| **sizes-Env**              |             16 |             16 | 0               |         |
| **sizes-Value**            |             24 |             24 | 0               |         |
| **symbols-bytes**          |     16,474,336 |     16,474,346 | 🡕 10            |   0.00% |
| **symbols-number**         |        376,416 |        376,417 | 🡕 1             |   0.00% |
| **values-bytes**           |  6,856,505,376 |  6,316,584,624 | 🡖 539,920,752   |  -7.87% |
| **values-number**          |    285,687,724 |    263,191,026 | 🡖 22,496,698    |  -7.87% |
