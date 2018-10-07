From: "jameysharp" <jameysharp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos system-activation: support activation scripts run in a user context
Date: Sun, 07 Oct 2018 18:18:49 +0000
Message-ID: <47898.c427674764@nixpkgs.nixlore.dev>
In-Reply-To: <47898@nixpkgs.nixlore.dev>
References: <47898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47898#issuecomment-427674764
X-GitHub-Login: jameysharp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ooh, I like it. Although I think I'd like it even better if `nixos-activation.service` were instead `nixos-activation.target`. Then instead of `system.userActivationScripts`, you'd have `systemd.user.services` with `wantedBy = [ "nixos-activation.target" ];`.
