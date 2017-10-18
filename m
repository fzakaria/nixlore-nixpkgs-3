From: "Gabriella439" <Gabriella439@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] `NIX_PATH`-free `nixpkgs`
Date: Wed, 18 Oct 2017 19:12:28 +0000
Message-ID: <30399.c337697878@nixpkgs.nixlore.dev>
In-Reply-To: <30399@nixpkgs.nixlore.dev>
References: <30399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30399#issuecomment-337697878
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti: The strongest argument is the one that @cleverca22 gave.  Our code base used to be fully of impure `<nixpkgs>` references that people would keep introducing unwittingly.  We wasted a **LOT** of time hunting down and fixing build failures and cache misses due to these impure references.  Emptying the `NIX_PATH` is the only way to systematically ensure that you have no such references
