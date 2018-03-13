From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qt*: Failing builds with nix-build, success in nix-shell
Date: Tue, 13 Mar 2018 17:59:20 +0000
Message-ID: <36903.c372760797@nixpkgs.nixlore.dev>
In-Reply-To: <36903@nixpkgs.nixlore.dev>
References: <36903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36903#issuecomment-372760797
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`/bin/sh` used by Nix has long-since included those features, certainly support for `command`.

Fixing this to use bash would be best and would fix many failures over on the ZHF issue.

Wait-- did nix 2 get backported to 17.09 without the sandbox shell fix? If so that should be remedied....

We even provide a working fallback in Nix's release.nix (https://github.com/NixOS/nix/commit/6964131cd716b2ccf9d1f0a817b5cac483f87a9b) to avoid this exact issue :/.

Please confirm/let me know if it's the case that 17.09 provides broken Nix (aka uses overly limited /bin/sh).
