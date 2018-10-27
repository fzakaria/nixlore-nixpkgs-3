From: "qolii" <qolii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] RFC: hostapd: extend module to allow multiple APs.
Date: Sat, 27 Oct 2018 20:03:18 +0000
Message-ID: <49171.c433651062@nixpkgs.nixlore.dev>
In-Reply-To: <49171@nixpkgs.nixlore.dev>
References: <49171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49171#issuecomment-433651062
X-GitHub-Login: qolii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A thought: given that we are faced with a breaking change anyway, would it be worthwhile to add a `bridge` field to the submodule, and then have hostapd service unit `bindsTo` and `after` the bridge's device unit? I don't know if there is currently an actual dependency on that, but I think there should be.
