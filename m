From: "appetrosyan" <appetrosyan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can I replace systemd with OpenRC or runit on NixOS?
Date: Fri, 18 Jun 2021 11:28:01 +0000
Message-ID: <24346.c863969811@nixpkgs.nixlore.dev>
In-Reply-To: <24346@nixpkgs.nixlore.dev>
References: <24346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24346#issuecomment-863969811
X-GitHub-Login: appetrosyan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue here is that nixOS uses `systemd` in a non mission-critical manner. Generations ran fine on grub, and `systemd-boot` isn't really `systemd` the PID-0. At the end of https://github.com/bedrocklinux/bedrocklinux-userland/issues/221 there were a few examples of projects that managed to use a nixOS-like system, that didn't depend on systemd. Considering the strengths of `nix` this is likely the best way forward.
