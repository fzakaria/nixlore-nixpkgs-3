From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab-workhorse: migrate to using buildGoPackage
Date: Mon, 24 Dec 2018 01:52:50 +0000
Message-ID: <52581.c449676009@nixpkgs.nixlore.dev>
In-Reply-To: <52581@nixpkgs.nixlore.dev>
References: <52581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52581#issuecomment-449676009
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks `pkgs/applications/version-management/gitlab/update.py`, for `gitlab-workhorse` (like it's already broken for `gitlab-shell`, see description of https://github.com/NixOS/nixpkgs/pull/50962):

> For some weird reason in how go packages are being built, `meta.position` for `gitlab-shell` points to `pkgs/development/go-modules/generic/default.nix`, so `update-source-version` isn't able to bump this automatically (but we show the version and hash to bump to on the console).

Since then, the discovered location `meta.position` seems to have moved again: `
```
/nix/store/5chw603011946kg8w42961zsp4p4shr9-common-updater-scripts/bin/.update-source-version-wrapped: error: Couldn't locate old source hash '1r75jj0xb4jv5fq2ihxk0vlv43gsk523zx86076mwph1g75gi1nz' (or it appeared more than once) in '/home/flokli/dev/nixos/nixpkgs-2/lib/attrsets.nix'!
```

I agree it makes a lot of sense to switch to `buildGoPackage`, but updating gitlab and all dependencies is a bit complicated to do manually - so having tooling for it is nice.

Any idea how to fix `update-source-version` for `buildGoPackage` derivations?
