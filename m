From: "craff" <craff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] weston now compiles ! but I could not run it
Date: Wed, 19 Jun 2013 20:45:32 +0000
Message-ID: <649.c19713606@nixpkgs.nixlore.dev>
In-Reply-To: <649@nixpkgs.nixlore.dev>
References: <649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/649#issuecomment-19713606
X-GitHub-Login: craff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fixed gbm.pc, but this is not the problem. And in fact I don't see the point of the moving at all.
If you have both mesa_noglu and mesa_full, they do not share $out, so we gain nothing. If people need the big mesa they have to pay the price. What we should avoid is to have both mesa_full and mesa_noglu installed.
