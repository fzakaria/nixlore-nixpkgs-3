From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 18.03 Zero Hydra Failures (generic + x86_64-linux)
Date: Wed, 07 Mar 2018 23:50:21 +0000
Message-ID: <36453.c371327047@nixpkgs.nixlore.dev>
In-Reply-To: <36453@nixpkgs.nixlore.dev>
References: <36453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36453#issuecomment-371327047
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`qttools` [build failure](https://hydra.nixos.org/build/70735998/nixlog/1) blocks lots of things--looks like a /bin/sh problem or otherwise missing some easy native deps.  Seems okay on master but don't see reason why, maybe builder-specific? Anyway worth fixing that as it blocks many other packages.

Other qt-related packages similarly fail, here's `qdirstat`: https://hydra.nixos.org/build/70737278/nixlog/1 .  Builds locally, suspect that machine needs an update to use a fixed/functioning /bin/sh.
