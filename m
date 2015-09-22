From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-prefetch-scripts: Add prefetcher for github
Date: Tue, 22 Sep 2015 15:06:32 +0000
Message-ID: <9978.c142317215@nixpkgs.nixlore.dev>
In-Reply-To: <9978@nixpkgs.nixlore.dev>
References: <9978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9978#issuecomment-142317215
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually nix-prefetch-git has the same problem as nix-prefetch-zip: it does not generate the correct output path, so it does not work for large repositories that you want to only download once.

Here is my testing on a small repo:

```
nix-prefetch-git: /nix/store/0qrzq7ikblxg9fnqv1g5y7h69zbsp2n2-git-export
  hash d2f2740100cc2892da0b706b371c3edada7814e854f86e28f3f284f42320a2cb
  (= 1jx240iz917jycl6xy2lx0a7inns7qf3fsvh1gd94a6c000p9wnj)
nix-prefetch-url: /nix/store/yj2bqq28s2a8fw7n3dkbk55lylvibmz2-6cbd7c5dcdad5beee3a870e60cacaf0a3a1b0dee.tar.gz
  hash 0ppz57kzr5znidi97kk294cs2v82dw0g9v7kkfv4xyw143c236qr
nix-prefetch-zip: /nix/store/0912hgki3fn12yyj4aahv6jnsbz5bqvm-6cbd7c5dcdad5beee3a870e60cacaf0a3a1b0dee.tar.gz
  hash 1jx240iz917jycl6xy2lx0a7inns7qf3fsvh1gd94a6c000p9wnj
fetchFromGitHub:  /nix/store/j4cmz4jin1y60cg6zjav7qzj00rqmr79-cq-challenge-markup-6cbd7c5dcdad5beee3a870e60cacaf0a3a1b0dee-src
  hash 1jx240iz917jycl6xy2lx0a7inns7qf3fsvh1gd94a6c000p9wnj
```
