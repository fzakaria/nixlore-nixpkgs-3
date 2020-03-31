From: "hlolli" <hlolli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: graalvm8: fails on darwin with "Error compiling query code"
Date: Tue, 31 Mar 2020 20:12:59 +0000
Message-ID: <83772.c606849577@nixpkgs.nixlore.dev>
In-Reply-To: <83772@nixpkgs.nixlore.dev>
References: <83772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83772#issuecomment-606849577
X-GitHub-Login: hlolli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On top off my head, yes, I noticed right away on hydra after the last merge that darwin was failing. The sandbox on darwin isn't as sandboxed as on linux so it had some apple framework dependencies missing. Every time I bump graalvm I end up a bit burnt out :D it's so time consuming. I think I'll look at 20x soon and fix that darwin bug in the way, I also noticed that node-graal is compiled but isn't returning a binary. That needs fixing too, but for the darwin bug, I think it's easy from the hydra-logs.
