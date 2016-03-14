From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Expose arguments provided by callPackage on the derivation.
Date: Mon, 14 Mar 2016 19:14:53 +0000
Message-ID: <13890.c196482092@nixpkgs.nixlore.dev>
In-Reply-To: <13890@nixpkgs.nixlore.dev>
References: <13890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13890#issuecomment-196482092
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra 

> This is needed to extract a super set of the runtime dependencies of each package.

Also note, that this is optimizable [1] if Hydra generates the list of runtime dependencies that we can use to filter out the list of compile time dependencies.

[1] https://github.com/nbp/nixpkgs-2/commit/379bd7a9fb3d7fdcc349139029a8b108829d22b5#diff-6f02ac4df31c89f3bea0ac0097389e3bR201
