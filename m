From: "ZeikoFr" <ZeikoFr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools.pullImage does not handle proxies correctly
Date: Mon, 07 Dec 2026 19:13:06 +0000
Message-ID: <28118.c7493277175@nixpkgs.nixlore.dev>
In-Reply-To: <28118@nixpkgs.nixlore.dev>
References: <28118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28118#issuecomment-7493277175
X-GitHub-Login: ZeikoFr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`dockerTools.pullImage` no longer goes through the docker daemon: it uses skopeo in a fixed-output derivation with `impureEnvVars = lib.fetchers.proxyImpureEnvVars`, so the usual proxy variables are passed through.

Closing; feel free to reopen if this still happens on a current release.

Triage drafted with Claude Code (Claude Opus 5.5), reviewed by me.
