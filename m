From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check-meta: don't execute check-meta.nix 15,000 times
Date: Thu, 11 Apr 2019 19:50:09 +0000
Message-ID: <59323.c482280350@nixpkgs.nixlore.dev>
In-Reply-To: <59323@nixpkgs.nixlore.dev>
References: <59323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59323#issuecomment-482280350
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confusingly, this change causes the following diff when evaluating NixOS (`NIX_SHOW_STATS=1 GC_INITIAL_HEAP_SIZE=4g nix-instantiate ./nixos/release-combined.nix -A tested` on both):

| stat                       | before         | after          | Δ             | Δ%     |
|:---------------------------|---------------:|---------------:|:--------------|-------:|
| **cpuTime**                |        175.512 |        178.501 | 🡕 2.989       |  1.70% |
| **envs-bytes**             |  7,110,980,672 |  6,967,750,944 | 🡖 143,229,728 | -2.01% |
| **envs-elements**          |    346,235,864 |    336,395,340 | 🡖 9,840,524   | -2.84% |
| **envs-number**            |    271,318,360 |    267,286,764 | 🡖 4,031,596   | -1.49% |
| **gc-heapSize**            |  7,870,541,824 |  7,669,211,136 | 🡖 201,330,688 | -2.56% |
| **gc-totalBytes**          | 37,172,479,984 | 36,658,817,568 | 🡖 513,662,416 | -1.38% |
| **list-bytes**             |  1,886,163,472 |  1,884,438,064 | 🡖 1,725,408   | -0.09% |
| **list-concats**           |      6,898,114 |      6,874,673 | 🡖 23,441      | -0.34% |
| **list-elements**          |    235,770,434 |    235,554,758 | 🡖 215,676     | -0.09% |
| **nrAvoided**              |    328,826,638 |    321,852,002 | 🡖 6,974,636   | -2.12% |
| **nrFunctionCalls**        |    240,850,105 |    237,243,635 | 🡖 3,606,470   | -1.50% |
| **nrLookups**              |    144,849,265 |    141,527,066 | 🡖 3,322,199   | -2.29% |
| **nrOpUpdateValuesCopied** |    251,032,504 |    251,598,910 | 🡕 566,406     |  0.23% |
| **nrOpUpdates**            |     17,903,110 |     17,900,460 | 🡖 2,650       | -0.01% |
| **nrPrimOpCalls**          |    140,673,339 |    137,283,610 | 🡖 3,389,729   | -2.41% |
| **nrThunks**               |    294,642,528 |    286,528,418 | 🡖 8,114,110   | -2.75% |
| **sets-bytes**             |  9,464,291,088 |  9,470,524,344 | 🡕 6,233,256   |  0.07% |
| **sets-elements**          |    377,473,593 |    377,730,524 | 🡕 256,931     |  0.07% |
| **sets-number**            |     50,615,607 |     50,623,971 | 🡕 8,364       |  0.02% |
| **sizes-Attr**             |             24 |             24 | 0             |        |
| **sizes-Bindings**         |              8 |              8 | 0             |        |
| **sizes-Env**              |             16 |             16 | 0             |        |
| **sizes-Value**            |             24 |             24 | 0             |        |
| **symbols-bytes**          |      3,146,820 |      4,270,924 | 🡕 1,124,104   | 35.72% |
| **symbols-number**         |         82,808 |         95,442 | 🡕 12,634      | 15.26% |
| **values-bytes**           | 11,147,376,000 | 10,906,288,968 | 🡖 241,087,032 | -2.16% |
| **values-number**          |    464,474,000 |    454,428,707 | 🡖 10,045,293  | -2.16% |
