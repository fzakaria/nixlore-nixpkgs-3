From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: zotero. Flaky build inputs due to hammering archive.org
Date: Thu, 31 Dec 2026 15:55:58 +0000
Message-ID: <609634.c8258837444@nixpkgs.nixlore.dev>
In-Reply-To: <609634@nixpkgs.nixlore.dev>
References: <609634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/609634#issuecomment-8258837444
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231155558.pur4mApIB_vKd9CqVGLg6QWFvLNZQ0yWXYpdZPTBiT4@z>

Thanks for the reports. I did fall into error 429 recently and didn't immediately grasped the cause.
I'm currently pondering whether to remove the onecrl list entirely and rely on the bundled firefox esr version. Zotero seemingly disables the runtime updates, so clients are really reliant on the bundled revocation lists. But it would be similar to the plugin blocklist, which we just don't download/update for immutability.
I'll fix that also in https://github.com/NixOS/nixpkgs/pull/609202.
