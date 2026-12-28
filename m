From: "faukah" <faukah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] typstPackages: sync with Typst Universe as of 2026-12-27
Date: Mon, 28 Dec 2026 21:36:53 +0000
Message-ID: <608472.c8165077780@nixpkgs.nixlore.dev>
In-Reply-To: <608472@nixpkgs.nixlore.dev>
References: <608472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608472#issuecomment-8165077780
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@drupol this needs a revert since this'd block nixos-unstable.
https://github.com/NixOS/nixpkgs/pull/595040#issuecomment-7296922864

```toml
[zettyp-core."0.1.0"]
...
typstDeps = [
    "zettyp-lsp_0_1_0",
]

[zettyp-lsp."0.1.0"]
...
typstDeps = [
    "zettyp-core_0_1_0",
]
```
