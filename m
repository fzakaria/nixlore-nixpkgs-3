From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] top-level: add asOf helper
Date: Tue, 24 Jan 2017 09:18:45 +0000
Message-ID: <22058.c274749863@nixpkgs.nixlore.dev>
In-Reply-To: <22058@nixpkgs.nixlore.dev>
References: <22058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22058#issuecomment-274749863
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not really seeing the use of this. This adds a function to Nixpkgs to fetch Nixpkgs, which presents an obvious chicken-and-egg problem. Indeed you're better off using `fetchTarball`, which in the next Nix release supports a sha256 attribute (https://github.com/NixOS/nix/commit/06bbfb6004942bfcddd930e746ee7a2bfe5c3872).

Also the name `asOf` is very non-descriptive.
