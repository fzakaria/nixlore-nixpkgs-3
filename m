From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildDunePackage: add support function and use it in a few packages
Date: Mon, 05 Nov 2018 12:37:23 +0000
Message-ID: <49684.c435859316@nixpkgs.nixlore.dev>
In-Reply-To: <49684@nixpkgs.nixlore.dev>
References: <49684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49684#issuecomment-435859316
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build phases are described in the stdenv documentation: https://nixos.org/nixpkgs/manual/#sec-stdenv-phases . It is not different from `preBuild` etc, but since you are overwriting `buildPhase` and so on, you need to call `runHook` explicitly or else those phases are no longer called.
