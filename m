From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Inventory of Crypto libraries
Date: Wed, 16 Dec 2026 13:35:51 +0000
Message-ID: <598096.c7772530924@nixpkgs.nixlore.dev>
In-Reply-To: <598096@nixpkgs.nixlore.dev>
References: <598096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/598096#issuecomment-7772530924
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We still want 0.23.48 so that rustls *defaults* to PQC algorithms on TLS 1.3. Iirc older versions don't yet do that even when built against aws-lc. When it uses aws-lc from nixpkgs, the attack surface against rustls itself shrinks, but that doesn't yet make it entirely unproblematic. Of course it is much less of a problem than ring, for which we don't have *any* meaningful way to update the package or its algorithm implementation in nixpkgs.
