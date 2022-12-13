From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request `zulip` (server, not `zulip-desktop`)
Date: Tue, 13 Dec 2022 23:43:34 +0000
Message-ID: <50209.c1350072923@nixpkgs.nixlore.dev>
In-Reply-To: <50209@nixpkgs.nixlore.dev>
References: <50209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50209#issuecomment-1350072923
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It’s a reasonable wishlist item, but unlikely to be a priority any time soon. Even if you were to tear out the frontend, the backend depends on generated files too (e.g. `static/webpack-bundles/katex-cli.js`, `static/generated/{bots,emoji/*.json,pygments_data.json,timezones.json`, `templates/zerver/emails/compiled`). The closest thing to an overview of all there is to set up might be the `scripts/lib/upgrade-zulip-stage-2` and `tools/update-prod-static` scripts.
