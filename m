From: "FirelightFlagboy" <FirelightFlagboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/shells-environment: cannot overwrite non-directory '/bin' with directory '/.bin.tmp'
Date: Thu, 17 Dec 2026 21:58:34 +0000
Message-ID: <603826.c7822450082@nixpkgs.nixlore.dev>
In-Reply-To: <603826@nixpkgs.nixlore.dev>
References: <603826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/603826#issuecomment-7822450082
X-GitHub-Login: FirelightFlagboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed in #603960: the binsh activation snippet now removes a stale /.bin.tmp before creating the symlink and uses rm -rf after the exchange, so a leftover directory can no longer wedge every later activation with 'mv: cannot overwrite non-directory /bin with directory /.bin.tmp'. Workaround until merged: run 'rm -rf /.bin.tmp' once on the affected host.
