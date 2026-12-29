From: "steinerl" <steinerl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/netbird: keep routes and routing policy rules under systemd-networkd
Date: Tue, 29 Dec 2026 15:37:44 +0000
Message-ID: <605664.c8190768884@nixpkgs.nixlore.dev>
In-Reply-To: <605664@nixpkgs.nixlore.dev>
References: <605664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605664#issuecomment-8190768884
X-GitHub-Login: steinerl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@KakatkarAkshay I noticed that this change sets both `ManageForeignRoutes` and `ManageForeignRoutingPolicyRules` to `false` on my system, even though I'm not using NetBird.

Since the module is imported by default, these settings also apply when no NetBird clients are configured.

For comparison, the [wg-quick module](https://github.com/NixOS/nixpkgs/blob/a887d212401e49db97e97a7506608f5deac4e8cf/nixos/modules/services/networking/wg-quick.nix#L442-L455) only sets `ManageForeignRoutingPolicyRules` when at least one interface is configured.

Is this intentional?
