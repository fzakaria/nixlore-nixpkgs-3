From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkDerivation: Expose pname & version in meta
Date: Thu, 07 Nov 2019 12:16:10 +0000
Message-ID: <68620.c551055583@nixpkgs.nixlore.dev>
In-Reply-To: <68620@nixpkgs.nixlore.dev>
References: <68620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68620#issuecomment-551055583
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, this is definitely a concern but we do need some way to find the version. Since is not extractable from `name` in general case (for projects containing a `-[0-9]` or versions starting with `[^0-9]`), we either need to pass it through some channel that `nix-env` recognizes (like done using `meta` here), or teach Nix about `version` and `pname`.
