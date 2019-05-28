From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/96] Staging next
Date: Tue, 28 May 2019 15:56:32 +0000
Message-ID: <61657.c496578334@nixpkgs.nixlore.dev>
In-Reply-To: <61657@nixpkgs.nixlore.dev>
References: <61657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61657#issuecomment-496578334
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hydra:
- `x86_64-linux` seems just fine;
- `aarch64-linux` would need a couple more restarts for timed out stuff, but it does seem fine now already;
- `x86_64-darwin` &ndash; [probably too early to tell](https://hydra.nixos.org/eval/1521962?filter=x86_64-darwin&compare=1519954&full=#tabs-now-fail).  Periodically restarting aborted jobs is easy and cheap, but there are some bigger time outs (e.g. whole haskell), and also some other failures (e.g. `p11-kit` not passing some security-related checks).
