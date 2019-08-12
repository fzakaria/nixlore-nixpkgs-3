From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] CNVkit: init 0.9.6
Date: Mon, 12 Aug 2019 16:24:01 +0000
Message-ID: <64321.c520495415@nixpkgs.nixlore.dev>
In-Reply-To: <64321@nixpkgs.nixlore.dev>
References: <64321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64321#issuecomment-520495415
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the issue with nix-review is that it asks for python 2 and python 3 packages at the same time and this breaks the environment. When we run nix-shell manually we don't do that, so it doesn't break.

I noticed that `python37Packages.cnvkit` doesn't build because `python37Packages.pandas` is already at version 0.25.0 (`python27Packages.pandas` is at 0.24.2):
```
Collecting pandas<0.25.0,>=0.20.1 (from CNVkit==0.9.6)
  ERROR: Could not find a version that satisfies the requirement pandas<0.25.0,>=0.20.1 (from CNVkit==0.9.6) (from versions: none)
```
Looking at the release notes of the latest version 0.9.6 [1] it seems like it doesn't support pandas 0.25 yet.

[1] https://github.com/etal/cnvkit/releases
