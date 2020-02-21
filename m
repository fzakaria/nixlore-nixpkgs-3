From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openssh: 8.1p1 -> 8.2p1
Date: Fri, 21 Feb 2020 23:26:23 +0000
Message-ID: <80196.c589879298@nixpkgs.nixlore.dev>
In-Reply-To: <80196@nixpkgs.nixlore.dev>
References: <80196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80196#issuecomment-589879298
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Eval problems solved by disabling libfido2 feature for Darwin. This was caused because the libfido2 package does not build for Darwin at the moment (simply adding IOKit to libfido2 darwin package did not do the trick). That's why I limited libfido2 feature only to Linux.

Debian team meanwhile updated the gssapi patch for 8.2p1 so I also bumped openssh_gssapi to this version.

All is set for review. Also, we definitively want this in 20.03 as well.
