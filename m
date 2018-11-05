From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rngd: do not pass --version flag
Date: Mon, 05 Nov 2018 10:11:03 +0000
Message-ID: <49778.c435821417@nixpkgs.nixlore.dev>
In-Reply-To: <49778@nixpkgs.nixlore.dev>
References: <49778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49778#issuecomment-435821417
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh yes, sorry the upgrade to version 6.6 broke it.
In earlier versions the `-v` flag meant `--verbose` and `-V` was `--version`, now both are `--version`.
They didn't find verbose to be useful and removed it with no replacement.
Ergo: Change looks good.

nhorman/rng-tools@39573dfbdea1ce99959bbe50879e69f2798b452f
