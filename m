From: "wkral" <wkral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libguestfs fails install test on unstable
Date: Sat, 16 Feb 2019 17:55:11 +0000
Message-ID: <55656.c464367290@nixpkgs.nixlore.dev>
In-Reply-To: <55656@nixpkgs.nixlore.dev>
References: <55656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55656#issuecomment-464367290
X-GitHub-Login: wkral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke because of a new option added to the vagrant expression `withLibvirt` with a default value of true which adds the dependency on `libguestfs`. Overriding that value to false allows me to work around this issue.

Looking at nixpkgs/pkgs/development/libraries/libguestfs/default.nix, it appears testing is disabled in most situations, if it is an appliance, and building on hydra is also disabled. So it would seem that it broke somewhere along the line and there is nothing automated to catch that.
