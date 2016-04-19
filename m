From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apache: strip extra dirs.
Date: Tue, 19 Apr 2016 12:47:46 +0000
Message-ID: <14823.c211908732@nixpkgs.nixlore.dev>
In-Reply-To: <14823@nixpkgs.nixlore.dev>
References: <14823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14823#issuecomment-211908732
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In fact, I am not sure this should be merged. Our stripping strategy should be smarter that to try only bin/ and lib/ and just strip any ELF in the derivation.
Adding extra directories to strip on a per-derivation basis is just calling for issues.
