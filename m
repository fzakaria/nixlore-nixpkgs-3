From: "ShadowRZ" <ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: renpy and renpyMinimal don't evaluate due to sphinx and python version mismatch
Date: Sat, 26 Dec 2026 09:29:19 +0000
Message-ID: <607240.c8089740608@nixpkgs.nixlore.dev>
In-Reply-To: <607240@nixpkgs.nixlore.dev>
References: <607240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/607240#issuecomment-8089740608
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261226092919.t5SE1cagepCDOXx1aKAxrVsY0BfNA967xGnU1OoNg0Y@z>

@LRFLEW @UlyssesZh I think what happening here is due to this chain:

`renpyMinimal` -> `python312Packages.truststore` -> `python312Packages.aiohttp` -> `python312Packages.aiohappyeyeballs` -> `python312Packages.furo`, `python312Packages.sphinx` (`optional-dependencies` for docs)
