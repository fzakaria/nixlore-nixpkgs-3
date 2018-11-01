From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd timers can result in changed services not being restarted reliably
Date: Thu, 01 Nov 2018 17:58:18 +0000
Message-ID: <49415.c435128956@nixpkgs.nixlore.dev>
In-Reply-To: <49415@nixpkgs.nixlore.dev>
References: <49415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49415#issuecomment-435128956
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another service that have a suspicious `TimeoutStartSec=0`:

https://github.com/NixOS/nixpkgs/blob/89ede978a0614fd7215e0aa2c483df142cc79af9/nixos/modules/services/monitoring/osquery.nix#L81

(I [commented](https://github.com/NixOS/nixpkgs/commit/53426f6cb93f3fbaa2ad974659da271d08ea0594#r31138593)). (**Update:** [Answer](https://github.com/NixOS/nixpkgs/commit/53426f6cb93f3fbaa2ad974659da271d08ea0594#r31152895) that it's still unclear. I filed https://github.com/NixOS/nixpkgs/issues/49700 for it.)
