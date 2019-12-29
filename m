From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rambox: fix hash
Date: Sun, 29 Dec 2019 02:05:15 +0000
Message-ID: <76618.c569466912@nixpkgs.nixlore.dev>
In-Reply-To: <76618@nixpkgs.nixlore.dev>
References: <76618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76618#issuecomment-569466912
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Node doesn't provide on-disk reproducibility guarantees AFAIK

We can achieve a certain level of reproducibility by locking down the dependency tree (I don't know if we need to simply tweak package-lock.json for that or if we need a tool like `yarn2nix`).

Apart from that I think we should also consider reverting the source-build, I just started using `rambox`, but I think that it might be pretty counter-intuitibve if people using a release channel would have to regularly fix the hash.
