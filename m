From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vulkan and vulkan-headers are out of sync
Date: Tue, 03 Sep 2019 15:41:28 +0000
Message-ID: <67919.c527515961@nixpkgs.nixlore.dev>
In-Reply-To: <67919@nixpkgs.nixlore.dev>
References: <67919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67919#issuecomment-527515961
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would it be a solution to use unstable-small channel in such a case?

Should be possible. I haven't checked the Git history but it was updated 3h ago: https://howoldis.herokuapp.com/.

> Doing so would enable the small binary cache. At first sight cloning nixpkgs and building last versions from source seems less optimal.

Depending on the latest commits and current capacity of Hydra you might not have to build anything/much from source as Hydra regularly builds everything (but this is only theoretical, I'm usually following `nixos-unstable`).

You could also use a local Git clone instead of channels, follow the `nixos-unstable` channel and only cherry-pick https://github.com/NixOS/nixpkgs/commit/e54007370fafe4b0d50ce4f0b5dcfab34e80042d (that's what I did and usually do in general).
