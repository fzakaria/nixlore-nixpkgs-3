From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Scylladb: fix build under sandboxing
Date: Thu, 10 Oct 2019 10:55:18 +0000
Message-ID: <70576.c540515535@nixpkgs.nixlore.dev>
In-Reply-To: <70576@nixpkgs.nixlore.dev>
References: <70576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70576#issuecomment-540515535
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed yesterday and used de513680.  It would be possible to, say, use half of `--cores`, but such approaches seem relatively hacky.  2 GB seem still borderline-acceptable to me, as we have other builds eating a lot &ndash; when I started with Hydra's small nodes (`t4a` and `t4b`), I found that 8 GB was not enough for `--max-jobs 4 --cores 4` in our case and 12-16 seemed OK (with `/tmp/` _outside_ RAM, at least).
