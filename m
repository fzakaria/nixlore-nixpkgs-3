From: "adnelson" <adnelson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Python: support installing wheels
Date: Tue, 26 Apr 2016 17:41:13 +0000
Message-ID: <15010.c214823642@nixpkgs.nixlore.dev>
In-Reply-To: <15010@nixpkgs.nixlore.dev>
References: <15010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15010#issuecomment-214823642
X-GitHub-Login: adnelson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be honest I'm not sure that that one package `entrypoint` warrants an overhaul of the `buildPythonPackage` function. In general the whole _raison d'être_ of wheels is obviated by nix anyway, so I can't imagine many packages will need them (the fact that we haven't needed them yet is telling). In the case of this one package, simply fetching from git, and/or using `mkDerivation` would be fairly straightforward.
