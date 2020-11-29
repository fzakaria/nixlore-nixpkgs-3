From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-sandbox: A generic sandboxing module
Date: Sun, 29 Nov 2020 20:09:43 +0000
Message-ID: <87661.c735446816@nixpkgs.nixlore.dev>
In-Reply-To: <87661@nixpkgs.nixlore.dev>
References: <87661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87661#issuecomment-735446816
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes agreed, hardening from upstream is nice. But this doesn't conflict with this PR at all. Just because upstream doesn't harden doesn't mean we can still do so in NixOS.

This PR is problematic, as it provides a huge footgun. When enabled, it provides two handwavy sandboxing options (quoting from the description):

 - 1: basic sandboxing, probably not breaking anything
 - 2/full: the highest amount of sandboxing this module supports right now.

This is mostly tooling for other NixOS module authors. If you were to write a new module, you would probably pick `1`, because you "want to have some sandboxing", but don't want to research the exact sandboxing mechanisms. You probably won't pick `2/full`, because you don't want to see eventual breakage.

What would then happen is that more and more module authors would simply set `1`, possibly adding some overrides if stuff doesn't work, without knowing what exactly is enabled.

In the future, when there's more sandboxing options, people will be afraid to touch the sandboxing module itself, and what is enabled by `1`,  because the description says "probably not breaking anything".
This effectively means we can't gradually introduce new sandboxing options without ensuring every service still works.

Again, I think sandboxing should be a conscious and fine-grained decision per service, ideally already done by upstream, or the downstream nixpkgs maintainers. I don't think a coarse "sandboxing shotgun" is the right way here. Also, hiding sandboxing options by an arbitrary number will make comparing with upstream systemd units, if they appear, much harder.
