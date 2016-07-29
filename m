From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rustc fail to build on Darwin
Date: Fri, 29 Jul 2016 16:16:00 +0000
Message-ID: <15031.c236224321@nixpkgs.nixlore.dev>
In-Reply-To: <15031@nixpkgs.nixlore.dev>
References: <15031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15031#issuecomment-236224321
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, the `rustc` and `cargo` bootstrapping setups don't work on `darwin`. It is hopefully a simple matter of splicing out the calls to `patchelf`, but I still see the above mentioned errors when building on darwin, so I won't open a PR as I can't actually build `rustc`.

Can anyone suggest why this at some point worked on hydra when it doesn't work locally for @sirn or I?
