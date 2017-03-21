From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] iana-etc: 2.30 -> 20170317
Date: Tue, 21 Mar 2017 09:55:09 +0000
Message-ID: <24053.c288028538@nixpkgs.nixlore.dev>
In-Reply-To: <24053@nixpkgs.nixlore.dev>
References: <24053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24053#issuecomment-288028538
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@c0bw3b That's impure though. In Nix, you cannot have packages that fetch the latest version from upstream. Otherwise you could have two systems built from identical Nixpkgs, where one fails because it has an outdated version of /etc/services and the other succeeds. That violates the reproducibility goals.
