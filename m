From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] lib.makeOverridable: Propagate function arguments
Date: Sat, 31 Aug 2019 14:44:57 +0000
Message-ID: <67809.c526836112@nixpkgs.nixlore.dev>
In-Reply-To: <67809@nixpkgs.nixlore.dev>
References: <67809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67809#issuecomment-526836112
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm that doesn't look very good, why would eval time go up this much? I call bad luck, let's try again

@GrahamcOfBorg eval

This was the result for reference:

| stat | before | after | Δ | Δ% |
| --- | --- | --- | --- | --- |
| cpuTime | 189.76 | 225.71 | ↗ 35.95 | 18.94% |
| envs-bytes | 3,013,206,344 | 3,022,604,696 | ↗ 9,398,352 | 0.31% |
| envs-elements | 162,003,077 | 162,976,653 | ↗ 973,576 | 0.60% |
| envs-number | 107,323,858 | 107,424,467 | ↗ 100,609 | 0.09% |
| gc-heapSize | 11,828,391,936 | 11,878,723,584 | ↗ 50,331,648 | 0.43% |
| gc-totalBytes | 23,316,522,048 | 23,352,482,976 | ↗ 35,960,928 | 0.15% |
| list-bytes | 1,591,287,664 | 1,591,287,664 | 0 |  |
| list-concats | 7,288,187 | 7,288,187 | 0 |  |
| list-elements | 198,910,958 | 198,910,958 | 0 |  |
| nrAvoided | 151,146,250 | 151,485,068 | ↗ 338,818 | 0.22% |
| nrFunctionCalls | 93,631,170 | 93,731,779 | ↗ 100,609 | 0.11% |
| nrLookups | 75,657,344 | 75,682,341 | ↗ 24,997 | 0.03% |
| nrOpUpdateValuesCopied | 230,487,746 | 230,496,380 | ↗ 8,634 | 0.00% |
| nrOpUpdates | 12,981,495 | 12,984,373 | ↗ 2,878 | 0.02% |
| nrPrimOpCalls | 66,132,513 | 66,132,513 | 0 |  |
| nrThunks | 155,344,587 | 155,998,851 | ↗ 654,264 | 0.42% |
| sets-bytes | 7,771,229,080 | 7,772,720,896 | ↗ 1,491,816 | 0.02% |
| sets-elements | 314,516,021 | 314,568,889 | ↗ 52,868 | 0.02% |
| sets-number | 27,855,572 | 27,883,445 | ↗ 27,873 | 0.10% |
| sizes-Attr | 24 | 24 | 0 |  |
| sizes-Bindings | 8 | 8 | 0 |  |
| sizes-Env | 16 | 16 | 0 |  |
| sizes-Value | 24 | 24 | 0 |  |
| symbols-bytes | 15,190,949 | 15,190,922 | ↘ 27 | -0.00% |
| symbols-number | 334,133 | 334,134 | ↗ 1 | 0.00% |
| values-bytes | 5,461,096,464 | 5,477,392,272 | ↗ 16,295,808 | 0.30% |
| values-number | 227,545,686 | 228,224,678 | ↗ 678,992 | 0.30% |
