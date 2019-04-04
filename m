From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pyarrow fails to build
Date: Thu, 04 Apr 2019 17:08:40 +0000
Message-ID: <58717.c479983582@nixpkgs.nixlore.dev>
In-Reply-To: <58717@nixpkgs.nixlore.dev>
References: <58717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58717#issuecomment-479983582
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alexvorobiev So the issue here is that the "nixpkgs-unstable" didn't advance far enough to include my fix yet. I don't know the exact reason, there might be some unrelated test failing.
I see that the channels "nixos-unstable-small" and "nixos-19.03" already include the fix. Alternatively you could use a following override:
```nix
python3Packages.pyarrow.overrideAttrs (old: {
  buildPhase = builtins.replaceStrings ["build_ext --with-parquet"] [""] old.buildPhase;
  PYARROW_WITH_PARQUET = true;
})
```
