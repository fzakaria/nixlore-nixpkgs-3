From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkl: include pkgconfig files
Date: Wed, 18 Sep 2019 01:40:38 +0000
Message-ID: <68927.r289630112@nixpkgs.nixlore.dev>
In-Reply-To: <68927@nixpkgs.nixlore.dev>
References: <68927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68927#pullrequestreview-289630112
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This package is 600+ MB of pre-built binaries, so *ideally* we keep as much of the unmodified stuff as possible in a fixed-output derivation and make the `mkl` package itself a non-fixed wrapper package that symlinks the base package + installs the pcfiles.  

We already have the src fetches as a fixed-output derivation, though, so I'm personally OK with this as it stands, since we won't have unnecessary network traffic on rebuilds, and the auto-optimizing stores with hard-linking ought to do the work of de-duplicating the binaries on disk for us without us having to maintain extra complexity in the expression itself.

Moreover, due to the non-free license this is not built by Hydra or stored on the community S3 bucket, so there isn't a cost consideration for the NixOS organization itself.

Reviewed-by: bhipple <bhipple@users.noreply.github.com>
