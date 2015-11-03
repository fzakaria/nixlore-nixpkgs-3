From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ATLAS build fail on darwin
Date: Tue, 03 Nov 2015 22:23:18 +0000
Message-ID: <10808.c153508166@nixpkgs.nixlore.dev>
In-Reply-To: <10808@nixpkgs.nixlore.dev>
References: <10808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10808#issuecomment-153508166
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Speaking as a maintainer of OpenBLAS and ATLAS in Nixpkgs and a user of both, OpenBLAS is superior to ATLAS in almost every way. This is particularly true from the perspective of binary caches. The binary cache version of ATLAS is optimized for whichever Hydra node it is built on. OpenBLAS uses dynamic architecture detection so the binary cache version will be well-optimized for all the platforms we support. OpenBLAS should be a drop-in replacement for any package using ATLAS; I _strongly_ encourage switching.
