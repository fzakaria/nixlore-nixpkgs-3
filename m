From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix-daemon: order after nss-user-lookup.target
Date: Fri, 25 Dec 2026 20:47:50 +0000
Message-ID: <590318.c8076082840@nixpkgs.nixlore.dev>
In-Reply-To: <590318@nixpkgs.nixlore.dev>
References: <590318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590318#issuecomment-8076082840
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's plenty of services out there that might rely on NSS lookups to work, and fail in funny ways later. I'm not sure what's the best way forward for this is.

We can fix this for nix-daemon, sure, but ultimately glibc still treats nsncd as a caching mechanism and falls back to resolving on its own (which we cannot support on NixOS, as it's random potentially incompatible .so files loaded into random processes, yuck).

A cleaner approach would be to make nsncd socket-activated, causing processes to start up nsncd when requesting (and blocking until it's started). When I tried that, it caused various race conditions in systemd itself. Maybe this has improved since?

Else we might want to special-case nss somehow in s-t-c?
