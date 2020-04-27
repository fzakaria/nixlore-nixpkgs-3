From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/boot: add option to disable initrd
Date: Mon, 27 Apr 2020 18:50:22 +0000
Message-ID: <80114.c620166881@nixpkgs.nixlore.dev>
In-Reply-To: <80114@nixpkgs.nixlore.dev>
References: <80114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80114#issuecomment-620166881
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It would be nice to backport to 20.03, so https://github.com/NixOS/mobile-nixos would work with 20.03

While I agree that it *should be safe enough*, doing this on account of Mobile NixOS alone shouldn't be the deciding factor. Right now, to reduce complexity, it is expected that Mobile NixOS is built against the ever-evolving nixos-unstable channel. I do not know if there are other incompatibilities with 20.03, and do not try to keep it backward compatible for now.

Though, with that said, if there are incompatibilities, it would be fine if contributions can be provided, conditional on the imported nixpkgs revision.

I am ±0 with backporting *for* Mobile NixOS, -1 for backporting a change in NixOS past the freeze. Though with that said, this change *is* pretty self-contained and safe. So maybe +1 as far as risk goes (where +1 is not risky at all).
