From: "dhess" <dhess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitlab: Store secrets in files rather than the store
Date: Sat, 02 Dec 2017 02:47:31 +0000
Message-ID: <31358.c348662489@nixpkgs.nixlore.dev>
In-Reply-To: <31358@nixpkgs.nixlore.dev>
References: <31358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31358#issuecomment-348662489
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have one other request for this patch (and thank you for the work!) -- can you add `after` and `wants` dependencies on `"keys.target"`, so that those of us who use NixOps can safely deploy these secrets via `deployment.keys`?

It's rare for a NixOS service to do this, but there is precedent: c.f., https://github.com/NixOS/nixpkgs/blob/1741042388aa62b3814515b1734c6d6874675d55/nixos/modules/services/mail/dovecot.nix#L340
