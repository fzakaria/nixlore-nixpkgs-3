From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/dnscrypt-wrapper: use dnscrypt-proxy1
Date: Mon, 11 May 2020 13:58:37 +0000
Message-ID: <85900.c626718565@nixpkgs.nixlore.dev>
In-Reply-To: <85900@nixpkgs.nixlore.dev>
References: <85900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85900#issuecomment-626718565
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Honestly, while packaging dnscrypt-proxy1 or not is its own decision, its codebase is probably not worth worrying about too much in the context of a dnscrypt-wrapper module, because dnscrypt-wrapper is itself a fork of the dnscrypt-proxy 1.x code that has [barely been touched in years](https://github.com/cofyc/dnscrypt-wrapper/commits/master); the fork of dnscrypt-proxy 1.x re-added in this commit [is not really any less active](https://github.com/dyne/dnscrypt-proxy/commits/master) and I wouldn't be surprised if it actually has security fixes that dnscrypt-wrapper hasn't inherited.

Personally, I think this mostly means that it might not be the greatest idea to have integration with dnscrypt-wrapper upstream, but I feel bad about responding "maybe we should just remove this" when someone has gone out of their way to fix it 😅
