From: "joelmo" <joelmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graph-tool: enable drawing and openmp for algorithms
Date: Tue, 17 Mar 2015 11:47:40 +0000
Message-ID: <6839.c82299385@nixpkgs.nixlore.dev>
In-Reply-To: <6839@nixpkgs.nixlore.dev>
References: <6839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6839#issuecomment-82299385
X-GitHub-Login: joelmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok I changed this, but is overriding really harder, I could call with `pkgs // pkgsWithOverridings`, it maybe would be hard to see where symbols come from if there were multiple `withs` but i'm not even sure if it would be much harder, say if I read this `with pkgs; { .... with pythonPackages; { ... }  }` I would start looking at pythonPackages for that symbol foremost, I think having `withs` may be easier to read.
