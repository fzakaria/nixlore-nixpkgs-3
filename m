From: "sbourdeauducq" <sbourdeauducq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchCargoTarball: sha256 depends on name
Date: Tue, 13 Oct 2020 16:17:36 +0000
Message-ID: <85703.c707853849@nixpkgs.nixlore.dev>
In-Reply-To: <85703@nixpkgs.nixlore.dev>
References: <85703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85703#issuecomment-707853849
X-GitHub-Login: sbourdeauducq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my - perhaps niche - use case, the new behavior is actually an impediment, because I am building many variants (with different compile-time options) of the same program with the same cargo dependencies. I am now forced to give all variants the same package name, even though I could otherwise easily give each variant an appropriate name. The alternatives are 1) tediously edit a dozen sha256s every time a dependency changes or 2) redefine ``fetchCargoTarball`` in my code (which sounds messy and fragile); none of them are very appealing.
