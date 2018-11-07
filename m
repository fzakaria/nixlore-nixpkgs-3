From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make `fetch*` source derivation names (optionally) more descriptive and homogenize them across fetchers
Date: Wed, 07 Nov 2018 10:54:57 +0000
Message-ID: <49862.c436585365@nixpkgs.nixlore.dev>
In-Reply-To: <49862@nixpkgs.nixlore.dev>
References: <49862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49862#issuecomment-436585365
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, we expressly switched to `source` last year to prevent the situation where every fetcher produced different store paths. This meant that (for instance) switching from `fetchGit` to `fetchTarball` would trigger a rebuild. See https://github.com/NixOS/nix/issues/904.
