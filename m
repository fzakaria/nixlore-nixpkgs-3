From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gcc: fix building cross-compiler on 32-bit host platforms
Date: Fri, 13 Mar 2020 21:36:08 +0000
Message-ID: <82510.c598922015@nixpkgs.nixlore.dev>
In-Reply-To: <82510@nixpkgs.nixlore.dev>
References: <82510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82510#issuecomment-598922015
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That fix looks pretty broken IMO. It just creates an empty output to satisfy Nix, but the target libraries will be missing.

Once master gets merged into staging, I will revert it in this PR.
