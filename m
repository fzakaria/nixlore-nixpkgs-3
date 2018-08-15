From: "ThomasMader" <ThomasMader@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Dlang update
Date: Wed, 15 Aug 2018 21:46:29 +0000
Message-ID: <44904.c413348452@nixpkgs.nixlore.dev>
In-Reply-To: <44904@nixpkgs.nixlore.dev>
References: <44904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44904#issuecomment-413348452
X-GitHub-Login: ThomasMader
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the Darwin build we once again have the problem with the shared tmp dirs. See https://github.com/NixOS/nixpkgs/issues/41099#issuecomment-392592297 for reference.

Why the Linux build was done again is funny, the previous build package must have been erased from the binary cache or something because my second build run just used a cached build.

Nevertheless this problem already occured and I opened https://github.com/NixOS/nix/issues/2155 but closed it because it seemed to be fixed in nix 2.0.2.
18.03 comes with 2.0.4 now so it's either a regression or the ofBorg build machine has an older nix version or it is something totally different.

Has someone access to that very same build machine to check the nix version?
