From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swig: fix cross compilation
Date: Tue, 18 Dec 2018 23:44:28 +0000
Message-ID: <51172.c448414375@nixpkgs.nixlore.dev>
In-Reply-To: <51172@nixpkgs.nixlore.dev>
References: <51172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51172#issuecomment-448414375
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah ideally it would use /usr/bin/env sh in this case. Although it is safe for now to just assume the build platform will always be the same in nix. build1 -> target will be a different drv from build2-> target even though they should in theory be the same.
