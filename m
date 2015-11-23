From: "krgn" <krgn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add Paket2Nix-1.0.2.0
Date: Mon, 23 Nov 2015 07:54:24 +0000
Message-ID: <11158.c158872212@nixpkgs.nixlore.dev>
In-Reply-To: <11158@nixpkgs.nixlore.dev>
References: <11158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11158#issuecomment-158872212
X-GitHub-Login: krgn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> - Use fetchNuGet for all these things that you are unziping straight out of nuget

OK, makes sense.

> - Use buildDotnetPackage for those things that you are building yourself

I have to see how/if its possible to work with `buildDotNetPackage`. I takes a different approach, but that might not be a big problem.

> - Prefer building from source rather than getting binary from Nuget when possible 

This is going to be very hard to automate, because of how the .NET ecosystem practically works. A lot of manual work is required to do this. It may be an approach to take for packaging this tool, but will be a big impediment for people who just want to get work done. The purpose of this tool is to make life as simple as possible to people starting out with .NET on Nix(OS) by automating the tedious parts.

> - Put all these derivations in pkgs/top-level/dotnet-packages.nix

I chose to put this in the tools directory, because that is where cabal2nix lives as well. This distinction seems to be useful, no? 

> (Some like Json and F# Compiler Services are already there btw)

Yes. But not necessarily in the right version. If I update them it might break other packages depending on the current one, right?
