From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lua: std._debug / std.normalize rename + move to automated.
Date: Sun, 14 Apr 2019 08:15:33 +0000
Message-ID: <57945.c482929517@nixpkgs.nixlore.dev>
In-Reply-To: <57945@nixpkgs.nixlore.dev>
References: <57945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57945#issuecomment-482929517
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I looked a bit into it and I think in the short term, just creating the directory is the best fix. I wonder if the luarocks check is correct or what happens during the installPhase 

The proposed alternative is to rework the buildLuarocks function to create a rock from a rockspec and then install it. While I like the split between build and install, it means compressing then uncompressing what we just compressed. So I will wait for an alternative that doesn't involve these unnecessary steps.
