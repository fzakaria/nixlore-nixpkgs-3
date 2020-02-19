From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ZERO Hydra Failures 20.03
Date: Wed, 19 Feb 2020 21:26:59 +0000
Message-ID: <80379.c588479463@nixpkgs.nixlore.dev>
In-Reply-To: <80379@nixpkgs.nixlore.dev>
References: <80379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80379#issuecomment-588479463
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I'd say the log doesn't seem complete.  I'm not sure.

If it did seem complete, I'd say this typically happens when a dependency of a build first fails but later someone restarts it (from a different depending build).  As logs are stored per `*.drv` and get over-written, so then you may see an old failure with a link to a log from a succeeding build.
