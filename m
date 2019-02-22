From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openblas: adjust makeFlags handling
Date: Fri, 22 Feb 2019 19:13:20 +0000
Message-ID: <56216.r206982656@nixpkgs.nixlore.dev>
In-Reply-To: <56216@nixpkgs.nixlore.dev>
References: <56216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56216#pullrequestreview-206982656
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Sounds good; I confirm `arpack` builds now.
Alternate way:
```nix
let # to fix highlighting
  NO_BINARY_MODE = toString (stdenv.hostPlatform != stdenv.buildPlatform)
```
- - -
It's just slightly confusing that the way you based your commit it's a no-op and only after merging with master it fixes things.  For reference, merging directly to master seems OK:
```
Estimating rebuild amount by counting changed Hydra jobs.
    502 x86_64-darwin
    678 x86_64-linux
```

Reviewed-by: vcunat <vcunat@users.noreply.github.com>
