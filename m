From: "et4te" <et4te@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildRustPackage now installs binaries to bin and libraries to lib
Date: Tue, 02 Oct 2018 07:04:16 +0000
Message-ID: <47556.c426170367@nixpkgs.nixlore.dev>
In-Reply-To: <47556@nixpkgs.nixlore.dev>
References: <47556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47556#issuecomment-426170367
X-GitHub-Login: et4te
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please change this pull request to the staging branch (since it rebuilds quite a lot).
> This will also require a local rebase + force push usually.
> Alternatively you can use `git cherry-pick` on the checked out staging branch.

Generally I agree that patches should go in staging. This change however is required for any Rust project which builds static libraries and changes a very small amount of code - it is a required bugfix for anyone writing Rust FFI code which depends on static libraries. IMO this qualifies for a change that should be expeditiously merged into master. If the final commit is deemed to not be appropriate (final) and requires extra future rebuilds then rebasing onto staging seems like a better idea but I don't think this is the case here.
