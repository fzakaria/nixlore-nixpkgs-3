From: "danielfullmer" <danielfullmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pulseaudio: Fix for missing zeroconf module
Date: Thu, 03 Aug 2017 03:08:57 +0000
Message-ID: <27885.c319855771@nixpkgs.nixlore.dev>
In-Reply-To: <27885@nixpkgs.nixlore.dev>
References: <27885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27885#issuecomment-319855771
X-GitHub-Login: danielfullmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure I understand. If `hasZeroconf` is false (as it would be in a default configuration), then `overriddenPackage` is just `cfg.package` (modulo anything `.override` may do with no arguments).

However, I did realize that `hardware.pulseaudio.package` is referred to elsewhere in the nixos module system, specifically `modules/services/x11/display-managers/{plasma5,default}.nix`. One of these involves starting the pulseaudio daemon from `hardware.pulseaudio.package`, which would not be the correct one if zeroconf support is enabled. I'm not sure what the right approach to that would be--exposing `overriddenPackage` as an internal option is one way, but seems kind of ugly. If we instead want to rely on socket-activation with systemd, then I think it can just be removed. I could file a separate bug for that if desired.
