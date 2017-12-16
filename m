From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchurl for private resources
Date: Sat, 16 Dec 2017 22:32:33 +0000
Message-ID: <32732.c352216589@nixpkgs.nixlore.dev>
In-Reply-To: <32732@nixpkgs.nixlore.dev>
References: <32732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32732#issuecomment-352216589
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue you found is about the fetcher built into Nix. It is used only for fetching from binary caches and for bootstrapping Nixpkgs. The `netrcPhase` and `netrcImpureEnvVars` used for fetching of the original sources were introduced in b71b7ee62234dbf1863e9595bfeed961e951e491.
