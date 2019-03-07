From: "GRBurst" <GRBurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protonmail-bridge: 1.1.1-1 -> 1.1.3-1
Date: Thu, 07 Mar 2019 11:19:50 +0000
Message-ID: <56926.c470488481@nixpkgs.nixlore.dev>
In-Reply-To: <56926@nixpkgs.nixlore.dev>
References: <56926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56926#issuecomment-470488481
X-GitHub-Login: GRBurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Tested and works, but could you add something like `ln -s $out/lib/protonmail-bridge $out/bin/Desktop-Bridge` for backwards compatibility?

Although backwards compatibility is generally advantageous, this often introduces unnecessary problems.
By time, it becomes harder to remove such links because users depend on that link, so removing it later is much more problematic.
Also people forget whether this code (or link) is necessary or just based on a cosmetic decision.

Therefore, I suggest to make a clean cut. I think that it is a minor problem currently.
