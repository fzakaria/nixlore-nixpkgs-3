From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix buildStackProject in nix-build
Date: Sat, 04 Nov 2017 12:16:25 +0000
Message-ID: <30072.c341892391@nixpkgs.nixlore.dev>
In-Reply-To: <30072@nixpkgs.nixlore.dev>
References: <30072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30072#issuecomment-341892391
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wizzup Yea. Having the ability to use this with `nix-build` is nice, but it's not super user friendly. We could resolve this by making the STACK_ROOT a derivation of its own, such that it only has to be rebuilt when the stack.yaml changes. In fact, we could even then let nix check parts of that derivation against a hash to help reassure the purity of it.
