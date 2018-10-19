From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild: init as package
Date: Fri, 19 Oct 2018 10:03:32 +0000
Message-ID: <48122.c431312985@nixpkgs.nixlore.dev>
In-Reply-To: <48122@nixpkgs.nixlore.dev>
References: <48122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48122#issuecomment-431312985
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zimbatm At first I agreed with the idea that it'd be nice to have `nixos-rebuild` be a regular package, but it's true it makes sense only in the NixOS context, and thus has no meaning on all other systems.

So it'd require, to make sense, to either add a `platforms.nixos` platform, which sounds overkill… or to live in the `nixos/` tree.

Now, maybe a NixOS overlay to nixpkgs could be done, containing these? That'd solve both issues, with both the scripts as actual packages and packages in `nixos/`, explicitly being marked for NixOS.
