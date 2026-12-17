From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perlPackages.cgi: 4.59 -> 5.02
Date: Thu, 17 Dec 2026 20:38:45 +0000
Message-ID: <588958.c7820237581@nixpkgs.nixlore.dev>
In-Reply-To: <588958@nixpkgs.nixlore.dev>
References: <588958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588958#issuecomment-7820237581
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes the legacy 2-arg form of `open()` is indeed problematic, and it should be deprecated.

But even taint checks would not prevent vulnerable code (that incorrectly checks input or not) from being vulnerable when passing unsafe input to that function.
