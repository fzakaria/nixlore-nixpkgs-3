From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] overlays: (partially) recursive merge
Date: Sat, 26 Jan 2019 17:30:43 +0000
Message-ID: <54266.c457849380@nixpkgs.nixlore.dev>
In-Reply-To: <54266@nixpkgs.nixlore.dev>
References: <54266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54266#issuecomment-457849380
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this was a fun idea, but too unpolished
- some lang-packages (like Python) don't work out of box with overlays self-fixpoint
- the `_merge` attributes indeed seem to be too ad-hoc

Now I have an idea that each overlay should have an attribute `overlayConfig`, which is a module (real module in module system), and `self.overlayConfig` should contain all the meta-information on how to guide overlays:
- which attr keys should be merged instead of replaced
- which attr keys should be traversed by hydra
- which attr keys should be listed in nix-env
- and maybe whether attr key is deprecated

But I'm not an expert in these internals...
