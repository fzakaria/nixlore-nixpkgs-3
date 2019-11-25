From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/containers: custom network namespaces
Date: Mon, 25 Nov 2019 23:56:10 +0000
Message-ID: <71328.r322651159@nixpkgs.nixlore.dev>
In-Reply-To: <71328@nixpkgs.nixlore.dev>
References: <71328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71328#pullrequestreview-322651159
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would be in favor of having this (one unit per NS) instead of waiting for a networkd implementation. Going with this PR will enable users with scripted networking the ability to use this (without handcrafting the units). Also being able to restart things that are being setup is nice. `networkd` doesn't have that support yet and probably wont for a while.

The main pain point I see is that we are providing users with a new foot gun. If you tear down a NS with your physical interfaces in it those will be gone until you reboot/do some unknown udev incarnations. Since we aren't really providing the tooling to move interfaces in the container that should e fine tho…
