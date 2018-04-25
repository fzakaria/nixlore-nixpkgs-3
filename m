From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-wide: disable `doCheck` and `doInstallCheck` where it fails
Date: Wed, 25 Apr 2018 09:16:41 +0000
Message-ID: <39463.r115094338@nixpkgs.nixlore.dev>
In-Reply-To: <39463@nixpkgs.nixlore.dev>
References: <39463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39463#pullrequestreview-115094338
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR adds `doCheck = false` to GHC version 8.2.2, but not to any of the other versions we have even though they'll surely need the same setting. I suppose this PR cannot be expected to be "complete" since that would be a lot of packages to compile, but still it might be worthwhile to point out that switching to `doCheck = true` would break a lot of packages -- even after these changes.
