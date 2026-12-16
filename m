From: "cpu" <cpu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Inventory of Crypto libraries
Date: Wed, 16 Dec 2026 13:42:29 +0000
Message-ID: <598096.c7772719056@nixpkgs.nixlore.dev>
In-Reply-To: <598096@nixpkgs.nixlore.dev>
References: <598096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/598096#issuecomment-7772719056
X-GitHub-Login: cpu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We still want 0.23.48 so that rustls defaults to PQC algorithms on TLS 1.3. Iirc older versions don't yet do that even when built against aws-lc.

It's unfortunately more nuanced than that. Older versions did default to PQC but building with `--no-default-features` and then forgetting to re-enable the PQ preference manually was somewhat common, so we made the feature a no-op in 0.23.48 and it's enabled even for `--no-default-features`.

> When it uses aws-lc from nixpkgs, the attack surface against rustls itself shrinks, but that doesn't yet make it entirely unproblematic.

Right, I'm asking what you think remains that makes it not entirely unproblematic. Can you share some specifics?

> it is much less of a problem than ring

Agreed x2. It hasn't been the default in rustls since v0.23.0 (released 2 years ago) and is deprecated in 0.23.48 👍 I'm in favour of continuing to discourage its use.
