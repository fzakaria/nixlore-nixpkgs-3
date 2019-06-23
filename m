From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchers: use a meaningful name
Date: Sun, 23 Jun 2019 20:23:16 +0000
Message-ID: <63596.c504783981@nixpkgs.nixlore.dev>
In-Reply-To: <63596@nixpkgs.nixlore.dev>
References: <63596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63596#issuecomment-504783981
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In this case, there is a confusion on whether the name should be part of the content. In a real CAS, it clearly should not. In this case, for good reasons, we are trying to mimic a CAS for these source paths, but we deprive ourselves from some ways to know where it comes from, that we would have in CASes as I see them.

Speaking of which, we could further narrow the gap from a real CAS by having `/nix/store/<hash>-nix-2.0.1-source.drv` producing `/nix/store/<hash2>-source` but I am not aware of any way to decouple the `.drv` name from the output path name.

BTW, "cas" may be a better name than "source", as it hints at the reason why we `constantify' it.
