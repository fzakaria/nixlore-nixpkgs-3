From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Port over Haskell fixes relating to Darwin to NG
Date: Thu, 05 Feb 2015 20:14:07 +0000
Message-ID: <6162.c73118113@nixpkgs.nixlore.dev>
In-Reply-To: <6162@nixpkgs.nixlore.dev>
References: <6162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6162#issuecomment-73118113
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe `doCheckOn` is the way to go? The function would take the expression that's assigned for `doCheck`, and we'd have `doCheck = drv: doCheckOn drv true` and `doCheck = drv: doCheckOn drv false`. That sounds nice.
