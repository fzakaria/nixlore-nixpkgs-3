From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sdistTarball requires all dependencies to be built, but this is not necessary
Date: Sun, 22 Jan 2023 13:55:42 +0000
Message-ID: <45020.c1399494583@nixpkgs.nixlore.dev>
In-Reply-To: <45020@nixpkgs.nixlore.dev>
References: <45020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45020#issuecomment-1399494583
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would recommend using `haskell.packages.*.cabalSdist` added in #174176 for this purpose which avoids both building dependencies and even compiling `Setup.hs`.

(I'm not sure if emptying configurePhase would be okay, but avoiding deps compilation could still be possible in `sdistTarball`)
