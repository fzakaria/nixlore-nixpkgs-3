From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add Paket2Nix-1.0.2.0
Date: Sun, 22 Nov 2015 14:43:49 +0000
Message-ID: <11158.c158764374@nixpkgs.nixlore.dev>
In-Reply-To: <11158@nixpkgs.nixlore.dev>
References: <11158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11158#issuecomment-158764374
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My suggestions:
- Use `fetchNuGet` for all these things that you are unziping straight out of nuget
- Use `buildDotnetPackage` for those things that you are building yourself
- Prefer building from source rather than getting binary from Nuget when possible
- Put all these derivations in `pkgs/top-level/dotnet-packages.nix`

(Some like Json and F# Compiler Services are already there btw)
