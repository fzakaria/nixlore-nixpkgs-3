From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wayland compiler error
Date: Tue, 06 Jun 2017 18:39:38 +0000
Message-ID: <26385.c306578969@nixpkgs.nixlore.dev>
In-Reply-To: <26385@nixpkgs.nixlore.dev>
References: <26385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26385#issuecomment-306578969
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There might be some mixup with impure paths, especially as it's on a system with populated `/usr/**`.  The `wl_proxy_marshal_constructor_versioned` symbol is only present in newer wayland versions (as we found in #16779).
