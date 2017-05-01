From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bfg-repo-cleaner: init -> 1.12.15
Date: Mon, 01 May 2017 19:14:31 +0000
Message-ID: <25396.c298406594@nixpkgs.nixlore.dev>
In-Reply-To: <25396@nixpkgs.nixlore.dev>
References: <25396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25396#issuecomment-298406594
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unless you go through some weird hoops that we haven't standardized yet, your source `sbt` build is going to be impure (it'll reach out to resolve ivy dependencies and even the scala compiler/stdlib itself), and thus will not work on Hydra or many Nix configurations.
