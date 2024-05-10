From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `fetchgit` with `leaveDotGit = true` is still not completely deterministic
Date: Fri, 10 May 2024 17:51:29 +0000
Message-ID: <8567.c2105027974@nixpkgs.nixlore.dev>
In-Reply-To: <8567@nixpkgs.nixlore.dev>
References: <8567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8567#issuecomment-2105027974
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Until git is fully deterministic, we can maybe solve this issue together with https://github.com/NixOS/nix/issues/969. In https://github.com/NixOS/nix/issues/969#issuecomment-2104999916 I propose an idea to try to formalize the notion that two derivations are equivalent. We need this in the above issue to obtain security without redownloading all the sources any time curl gets an update, and I propose to introduce a notion of trusted fetcher that can also be used to deal with non-deterministic derivations (this would be specified directly in nixpkgs, avoiding nix to grow with the list of fetchers).

Details are in https://github.com/NixOS/nix/issues/969#issuecomment-2104999916
