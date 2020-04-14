From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] linux_*_hardened: use linux-hardened patch set
Date: Tue, 14 Apr 2020 19:25:52 +0000
Message-ID: <84522.c613636445@nixpkgs.nixlore.dev>
In-Reply-To: <84522@nixpkgs.nixlore.dev>
References: <84522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84522#issuecomment-613636445
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can grant `CAP_SYS_ADMIN`, but it's equivalent to running the service as root. I'd personally prefer a distinct capability so that we could use it for browser sandboxes as well, but I guess the argument against would be that if you turn on `unprivileged_userns_clone` then you're worried about code paths incorrectly treating userns root as real root, so any escalation would give you `CAP_SYS_ADMIN` directly.

You could also just disable user namespaces entirely (`security.allowUserNamespaces = false;`) like the previous profile default; if your configuration worked before, it's likely that it was testing whether user namespaces are present and falling back to weaker sandboxing if not. In general, I would say that you're probably better off with unprivileged userns than foregoing sandboxing opportunities, but it's up to you to decide on the attack surface trade-off.
