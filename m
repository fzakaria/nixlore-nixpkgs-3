From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failing due to use of github's unstable archives
Date: Sun, 23 Dec 2018 00:18:14 +0000
Message-ID: <32780.c449605677@nixpkgs.nixlore.dev>
In-Reply-To: <32780@nixpkgs.nixlore.dev>
References: <32780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32780#issuecomment-449605677
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(triage) Do we have a solution or a workaround for this?

The linked comment mentions using `fetchFromGitHub` but that won't work as it uses `fetchurl` with the same archive url internally:
https://github.com/NixOS/nixpkgs/blob/98625b2bee4cd36f01de370b5a7af0b8121f4e78/pkgs/top-level/all-packages.nix#L290

For what it worth, I am not even sure the issue described is actually true. I haven't yet seen any sha change over time without a reason—it was always upstream re-tagging.
