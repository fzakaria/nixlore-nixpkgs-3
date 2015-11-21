From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add syndaemon configuration options
Date: Sat, 21 Nov 2015 14:07:35 +0000
Message-ID: <10889.c158645151@nixpkgs.nixlore.dev>
In-Reply-To: <10889@nixpkgs.nixlore.dev>
References: <10889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10889#issuecomment-158645151
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sindikat I think this would be fine, I will flag this bug as good-first-bug.

The idea of this bug would be to create a new module, as described in the manual [1] and to register a systemd job [2] which starts the `syndaemon` program which is already packaged as part of `xorg.xf86inputsynaptics`. 

This module can be tested manually by rebuilding the configuration of NixOS, and checking it it appears in the list of systemd services [3].

[1] http://nixos.org/nixos/manual/index.html#sec-writing-modules
[2] http://nixos.org/nixos/options.html (search for `systemd.services`)
[3] http://nixos.org/nixos/manual/index.html#sec-systemctl
