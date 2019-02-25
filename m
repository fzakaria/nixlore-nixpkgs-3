From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sshd: fix startWhenNeeded and listenAddresses combination for ipv6
Date: Mon, 25 Feb 2019 11:54:27 +0000
Message-ID: <56340.c466984259@nixpkgs.nixlore.dev>
In-Reply-To: <56340@nixpkgs.nixlore.dev>
References: <56340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56340#issuecomment-466984259
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, if I understand correctly, passing addr = `"::1"` wouldn't actually have worked anyway, and this change here would break `addr = "[::1]"`.
