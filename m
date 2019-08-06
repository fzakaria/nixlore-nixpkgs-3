From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Very slow evaluation and huge RAM usage with many nixos-containers
Date: Tue, 06 Aug 2019 13:46:48 +0000
Message-ID: <65690.c518676527@nixpkgs.nixlore.dev>
In-Reply-To: <65690@nixpkgs.nixlore.dev>
References: <65690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65690#issuecomment-518676527
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>There are two ways to move forward:
>1) make NixOS evaluation less costly

that would be great, but probably very hard

citing edolstra here: "KDE evaluation has gone from 1.2s to 6.5s in the last 3 years"

https://hydra.nixos.org/job/nixpkgs/trunk/metrics/metric/nixos.kde.time

Not because the system got slower, but because we have more modules and packages!

References: https://github.com/NixOS/nixpkgs/issues/57477

>or 2) allow "multiple-configurations" evaluations.

I think this is expected when the same nixpkgs is used. Everything else is bad design.

But also hard to change. Not sure if it is a priority since only causing problems with containers, VMs and NixOPS.

But in the long term, this should be improved for the Nix ecosystem to be able to grow.
