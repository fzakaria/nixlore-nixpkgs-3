From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Recommend buildGoPackage instead of buildGoModule in the nixpkgs manual
Date: Thu, 07 May 2020 09:27:43 +0000
Message-ID: <84826.c625139548@nixpkgs.nixlore.dev>
In-Reply-To: <84826@nixpkgs.nixlore.dev>
References: <84826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84826#issuecomment-625139548
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How is this never an issue on nixpkgs? because we never purge the cache?

Because once it's in the binary cache, the other builder machines will pick it up from there. Another factor is that the design of Hydra uses a single machine to evaluate and send the builds out, so even that machine has a consistent disk cache.
