From: "P-E-Meunier" <P-E-Meunier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Carnix: 0.7.2 -> 0.8.10
Date: Fri, 08 Jun 2018 18:02:06 +0000
Message-ID: <40587.c395840992@nixpkgs.nixlore.dev>
In-Reply-To: <40587@nixpkgs.nixlore.dev>
References: <40587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40587#issuecomment-395840992
X-GitHub-Login: P-E-Meunier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 there are lots of crates with lots of versions on crates.io. Importing them all would yield a fast-changing big file in nixpkgs.

What we could do is to only include the ones that are useful for binaries currently packaged in nixpkgs, which would require (1) some manual work to merge new deps into the file, and (2) automated checks on the nixpkgs repository.

Maybe these two tasks could be included in Carnix, at least (1) seems easy.
