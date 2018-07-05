From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build wineWow by default
Date: Thu, 05 Jul 2018 17:58:17 +0000
Message-ID: <32435.c402804673@nixpkgs.nixlore.dev>
In-Reply-To: <32435@nixpkgs.nixlore.dev>
References: <32435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32435#issuecomment-402804673
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ikervagyok 
The first step fixed these issues
> i've used this, but rebuild wine twice for a wow-build locally is time consuming. i believe it should be coming from the mirrors when there are more than a few people using/requesting it.

> The problem with wineWow is that complete build matrix is not available: e.g. there is no wineUnstableWow

What about 
> after looking at this again, would it make sense to let winetricks also depend on config.wine.release and config.wine.build, so people using a non-default wine only depend on one version?

Just override winetricks package, its a shell script, so building is zero time:
`winetricks.override { wine = wineWowPackages.staging; }`
config.wine.release and config.wine.build are not good settings to use because they may trigger a local wine rebuild.
