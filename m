From: "Patryk27" <Patryk27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: container with privateNetwork fails to start if name is too long
Date: Sun, 11 Apr 2021 07:22:32 +0000
Message-ID: <38509.c817262761@nixpkgs.nixlore.dev>
In-Reply-To: <38509@nixpkgs.nixlore.dev>
References: <38509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38509#issuecomment-817262761
X-GitHub-Login: Patryk27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@arianvp the issue is that [our scripts](https://github.com/NixOS/nixpkgs/blob/764448055551a4c664a1b0e2cecfc61731b32c5d/nixos/modules/virtualisation/nixos-containers.nix#L197) assume that a device named `ve-${containerName}` exists. On newer kernels (5.8+) it "just works" because systemd assigns altnames (so both `ve-${hash}` and `ve-${containerName}` exist and refer to the same interface), but it would fail on older kernels (where there's only `ve-${hash}` created).

In order to drop the assertion safely, instead of relying on `ve-${containerName}`, we could retrieve this shortened, hashed name from systemd - but last time I checked it (when I was implementing https://github.com/NixOS/nixpkgs/pull/100433), I couldn't find an easy, reliable way to ask systemd "what's name of interface for container %s?".
