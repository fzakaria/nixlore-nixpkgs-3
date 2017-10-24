From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: L2TP VPN "Cannot create run-dir " / how to restart network-manager with the latest derivations
Date: Tue, 24 Oct 2017 09:43:13 +0000
Message-ID: <30147.c338934796@nixpkgs.nixlore.dev>
In-Reply-To: <30147@nixpkgs.nixlore.dev>
References: <30147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30147#issuecomment-338934796
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is what I believe is the correct path (I will open a PR if no one contradicts me):
if networking.networkmanager.packages (https://nixos.org/nixos/options.html#networkmanager) contains l2tp then it should create the paths I used to create manually.

The presence of l2tp should also add "secrets" path to services.strongswan.secrets (https://nixos.org/nixos/options.html#strongswan)
