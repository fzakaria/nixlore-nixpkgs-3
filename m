From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Increase the system user id range
Date: Thu, 01 Aug 2019 00:07:18 +0000
Message-ID: <65698.c517067282@nixpkgs.nixlore.dev>
In-Reply-To: <65698@nixpkgs.nixlore.dev>
References: <65698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65698#issuecomment-517067282
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe it would be safe to switch services that don't need static uid's to `isSystemUser` (because existing systems will get the same id's from `/var/lib/nixos/{u,g}id-map`). `DynamicUser` might also be safe if systemd can handle this transition, this should be tested first.
