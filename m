From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Decide on a single vim plugin infrastructure
Date: Tue, 26 Feb 2019 12:25:08 +0000
Message-ID: <56338.c467418623@nixpkgs.nixlore.dev>
In-Reply-To: <56338@nixpkgs.nixlore.dev>
References: <56338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56338#issuecomment-467418623
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Specifying dependencies via `addon-info.json` is nice in theory however I don't see many plugins actually using this concept. Also since the most popular package managers are not using information. It is somewhat orthogonal since dependency resolution in the declarative nix case is independent from the the underlying plugin manager. We only have some simple test cases that simply create vim wrappers for the different backends. As those need to be tested interactively it is also in the interest to keep the complexity low here.
