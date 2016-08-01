From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ponyc: 0.2.1 -> 2016-07-26
Date: Mon, 01 Aug 2016 11:30:46 +0000
Message-ID: <17306.c236556406@nixpkgs.nixlore.dev>
In-Reply-To: <17306@nixpkgs.nixlore.dev>
References: <17306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17306#issuecomment-236556406
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Besides what @doublec said, someone on IRC was also trying to build a recent master commit using Nix, but some of the tests were failing (a `process` test because Nix doesn't have `coreutils` in a standard path, and some network tests because Nix disables network access when building packages).

I had run into similar issues before and had fixed them locally, so I thought it would be better to submit the fixes upstream so that people don't keep running into the same issues over and over, and waste time looking into them or trying to fix them.
