From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Why do these errors differ in nix-env and nix-shell?
Date: Wed, 22 Jul 2015 11:19:18 +0000
Message-ID: <6769.c123672559@nixpkgs.nixlore.dev>
In-Reply-To: <6769@nixpkgs.nixlore.dev>
References: <6769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6769#issuecomment-123672559
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Two solutions:
- Don't create $out in configurePhase, do it in installPhase instead.
- Set $out to some different value.
