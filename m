From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-nixos-26.05] nixos/security.wrappers: deny more env vars
Date: Wed, 30 Dec 2026 19:03:00 +0000
Message-ID: <609471.c8231539728@nixpkgs.nixlore.dev>
In-Reply-To: <609471@nixpkgs.nixlore.dev>
References: <609471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609471#issuecomment-8231539728
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't break python/bash/perl packages being run by wrappers, it simply stops those from getting their respective env vars passed through the wrapper. That is a MUCH smaller subset of functionality being broken, and that subset is directly and entirely unsafe. I feel fine with that.
