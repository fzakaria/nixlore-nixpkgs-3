From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/desktops: deduplicate removePackagesByName
Date: Thu, 17 Jan 2019 03:09:07 +0000
Message-ID: <54124.c455026308@nixpkgs.nixlore.dev>
In-Reply-To: <54124@nixpkgs.nixlore.dev>
References: <54124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54124#issuecomment-455026308
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am not sure whether it is okay to keep it in `gnome3`. On one hand, somewhere more central would make more sense since it is used by other DEs. But it is not very efficient function and moving to `lib` would cement it. Also we would probably need to create `lib/packages.nix` since this does not really fit anywhere.

I'd think ideally we should just be able to exclude any package from the default environment that is specified in `environment.systemPackages`. Not sure if that's picking too high though.
